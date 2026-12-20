# Architecture — 構成・依存境界・判断基準

本ドキュメントは `advent-door` の技術アーキテクチャ、パッケージ間の依存境界、技術選定（特に非導入の判断基準）、およびテスト設計方針を記録します。

---

## 1. Dart Pub workspaces による物理的な依存境界防衛

ルート [`pubspec.yaml`](../pubspec.yaml) で `workspace`（`sdk: ^3.6.0`）を定義し、Melos を使わずに単一 IDE 解析コンテキストとパッケージ境界の物理的分離を実現しています。

```text
apps/app (advent_door)          ──▶ packages/design_system (design_system)
apps/widgetbook (advent_door_widgetbook) ──▶ packages/design_system (design_system)
```

### 厳守すべき依存制約
- **`packages/design_system`**: 原則 **外部パッケージ依存ゼロ**（`flutter` SDK のみ。ただし Stitch 32 種オーナメントのベクター描画用に `flutter_svg` のみ例外許可）。`shared_preferences`、`url_launcher`、`widgetbook`、`riverpod` への依存を物理的に禁止する。
- **`apps/widgetbook`**: `design_system` と `widgetbook` のみに依存する。**`apps/app`（`advent_door`）への依存をゼロ** に保ち、ビジネスロジックや `SharedPreferences` を引き込まずに Pure View / コンポーネントをカタログ化できるようにする。
- **`apps/app`**: `design_system`、`shared_preferences`、`url_launcher` に依存する。`widgetbook` には依存しない。

---

## 2. Flutter 公式 App Architecture Concepts の採用

`apps/app` 内部は [Flutter 公式 App Architecture Concepts](https://docs.flutter.dev/app-architecture/concepts) に準拠したシンプルな 2 層（UI Layer / Data Layer）で構成します。

| レイヤー | 責務 | 主なクラス（予定含む） |
| :--- | :--- | :--- |
| **UI Layer — View** | 画面ラッパー。`ListenableBuilder` で `ViewModel` を購読し、`design_system` の Pure View（`AdventCalendarView`）へ状態とコールバックを繋ぐ。`kDebugMode` 限定のデバッグ時計 UI もここに置く。 | `AdventCalendarPage` |
| **UI Layer — ViewModel** | 画面状態（25 日分のセル状態・進捗カウント）とユーザー操作コマンド（登録・更新・削除・Markdown 出力）を公開する。状態通知には標準の `ChangeNotifier` を使用。 | `AdventCalendarViewModel` |
| **Data Layer — Repository** | Clock / Storage / Exporter を束ね、ドメインルール（5 状態判定・編集可否）とともに単一の窓口として ViewModel へ提供する。 | `AdventRepository` |
| **Data Layer — Service** | 外部 I/O や純粋な変換処理を担当する最小単位。 | `AdventClock`, `AdventStorage`, `AdventExporter` |

---

## 3. Riverpod 初期非導入・Melos 非導入の判断基準

「最初から過剰なツールを入れず、標準機構の限界が見えた時点で根拠を持って導入する」という方針をとります。

### Riverpod を初期導入しない理由と再評価基準
- **初期非導入の理由**:
  - MVP は単一画面・単一 `ViewModel` の小規模構成であり、Flutter 標準の `ChangeNotifier` + `ListenableBuilder` で状態管理と依存注入が十分に完結する。
  - パッケージ依存を増やさず、学習コスト・コード生成・ボイラープレートを最小化する。
- **導入を検討するタイミング（トレードオフ評価の観点）**:
  - 複数画面間で非同期状態（キャッシュ・再取得・エラー状態）を横断共有する必要が生じたとき
  - `ViewModel` / `Repository` 間の依存グラフが複雑化し、手動のライフサイクル管理（`dispose` や再生成）の保守コストが Riverpod 導入コストを上回ったとき

### Melos を初期導入しない理由と再評価基準
- **初期非導入の理由**:
  - 3 パッケージ固定の軽量モノレポでは、Dart 3.6+ の `Pub workspaces`（`resolution: workspace`）だけで依存解決と IDE 解析が完結し、追加のメタツールが不要。
- **導入を検討するタイミング**:
  - パッケージ数が大幅に増え、パッケージ横断のバージョン管理・Changelog 自動生成・フィルタ付き並列タスク実行の自動化が必要になったとき（その場合も Pub workspaces と共存可能な Melos 7 系を検討する）

---

## 4. テスト設計方針

AI 生成によるテスト肥大化（理解負債・検証負債）を防ぎ、最小のコストで高い信頼性を保つため、テストサイズと記述パターンを明確に棲み分けます。

### Small Unit Test（ロジック・ViewModel・純粋関数）
- **対象**: `apps/app/test/` 配下の `AdventClock`, `AdventExporter`, `AdventStorage`, `AdventCalendarViewModel` 等。
- **方針**: 外部依存（`SharedPreferences` 等）を排除・モック化し、ビジネスロジックと状態遷移を高速に検証する。
- **境界値の重視**: 日付マッピングの境界（11/30, 12/1, 12/25, 12/26, 1/31）や 5 状態判定など、バグが潜みやすい閾値を重点的に検証する。
- **記述ルール（AAA パターン）**: `Arrange` / `Act` / `Assert` を空行で明確に区切り、**1 テスト 1 Act** を徹底する。`Arrange` が肥大化する場合は依存過多の設計シグナルとして実装を見直す。

### Widget Test（不確実な箇所に絞る）
- **対象**: 操作・状態切替・Ephemeral State を持つ Molecule / Pure View（`packages/design_system/test/`）、および ViewModel と View の結合画面（`apps/app/test/`）。
- **やらないこと**: 自明な見た目や Atom 単体の過剰な Widget Test は書かない。また、`ViewModel` のドメインロジック検証を Widget Test に混ぜない（Unit Test に寄せる）。
- **記述ルール（Given-When-Then パターン）**: 前提条件（Given）・ユーザー操作（When）・観測できる結果（Then）の対応が読み取れる構造で記述する。

### Golden Test（VRT）
- 2 日間スプリントの MVP では対象外とし、カタログと目視確認で担保する。
- 後日拡張フェーズにおいて、リグレッション防止の自動化が必要になった段階で `widgetbook_golden_test` 等の導入を判断する。
