# DESIGN.md — デザイン判断基準・Pure UI 規約

本ドキュメントは `advent-door` の UI 設計における **判断基準（デザインハーネス）** です。人間・AI ともに UI コンポーネントやトークンを追加・変更する際は、必ず本規約に従ってください。

---

## 1. 体験方針（UX Principles）

### 「書く人」ではなく「読む人」のためのアドベントカレンダー
- 対象ユーザーは記事を執筆する人ではなく、**公開されているアドベントカレンダーの記事を毎日 1 つ読む人** です。
- 記事を読んで心に残った URL・タイトル・ひとことメモを、負担なくその日の扉にしまえる体験を最優先します。

### 3 ステップ・ペースト即登録
- 当日の未開放扉を開いた際の入力体験は、可能な限り摩擦を減らします。
  1. 当日の扉をタップする
  2. ダイアログ内の入力欄へ自動フォーカスされている状態に URL / テキストをペーストする
  3. **入力内容の変化（ペースト等）を検出した瞬間に「完了ボタンなし」で即保存** する

### 「当日限定編集」というあえての不便さ
- すべての過去日を後から自由に埋め戻せるのではなく、**当日** と **開封済み過去日（既に登録した日）** のみ編集・削除を許可します。
- **未開放の過去日**（読み忘れた日）と **未来日** は閲覧専用ロックとし、「その日だけの読書体験」を大切にするあえての不便さを演出します。
- ※ 12 月 1 日〜25 日以外の期間にリリースビルドを開いた場合でも体験できるよう、擬似日付マッピング（`day = now.day.clamp(1, 25)` を `2026-12-XX` に割り当て）を採用します。

### 世界観・ビジュアルモチーフ
- **クリスマス・オーナメント・扉の開閉** をモチーフにします。
- ベースは落ち着いた **ナイトネイビー** の夜空キャンバスに、**クリスマスレッド**（今日の強調・アクセント）、**フォレストグリーン**（開封済み扉）、**ゴールド**（点灯オーナメント）、**スノーホワイト**（本文・ハイライト）を配し、扉が開く瞬間の小さな高揚感を `AnimatedContainer` / `AnimatedScale` で表現します。

---

## 2. 1 階層セマンティックトークン方針（`ThemeExtension`）

Material Design 3（`ThemeData` / `ColorScheme.fromSeed`）を土台としつつ、過度な多階層化（3 層以上のエイリアスチェーン）を避けた **1 階層セマンティックトークン** を採用します。

### 構造ルール（`packages/design_system/lib/theme/advent_theme.dart`）
- **Primitive Tokens（非公開定数）**: `_PrimitiveColors` 等としてファイル内に閉じ込め、コンポーネントから生のカラーコードや数値を直接参照させない。
- **Semantic Tokens（公開 `ThemeExtension`）**: 用途・意味に直結した 1 階層トークンを `@immutable` クラスとして定義し、`copyWith` と `lerp` を実装する。
  - `AdventColors`: `canvasBackground`, `doorClosedSurface`, `doorTodayHighlight`, `doorOpenedSurface`, `doorLockedSurface`, `ornamentGlow`, `ornamentMuted`, `textPrimary`, `textMuted`
  - `AdventSpacing`: `xs`, `sm`, `md`, `lg`
  - `AdventRadii`: `door`, `card`, `badge`
  - 文字（Typography）: MD3 の `TextTheme` をベースに、必要な見出し・日付数字・補助テキストの階層を `ThemeData` 経由で統一適用する。
- **型安全なアクセス**: `extension AdventThemeX on ThemeData` を用意し、`Theme.of(context).adventColors` のように補完が効く形で参照する。

---

## 3. Pure UI 原則（`packages/design_system`）

`packages/design_system` 内のすべてのトークン・コンポーネント・Pure View は、アプリ固有のビジネスロジックや永続化手段から完全に独立させます。

### 禁止事項
1. **ビジネスロジック・Storage・外部通信の持ち込み禁止**
   - `SharedPreferences`、`AdventClock`、`AdventRepository`、`ViewModel` などを import しない。
   - コンポーネントは **表示用モデル（`AdventDoorUiState` 等）とコールバック（`VoidCallback`, `ValueChanged<String>` 等）のみ** を受け取る。
2. **コンポーネント自身に外部余白（`margin`）を持たせない**
   - レイアウト上の配置間隔は親ウィジェット（`Padding`, `Gap`, `GridView` の `spacing` 等）の責務とし、コンポーネントの再利用性と Widgetbook での単体表示精度を守る。

### 3 階層の役割分担
| 階層 | ディレクトリ | 役割 |
| :--- | :--- | :--- |
| **Atoms** | `lib/components/atoms/` | 最小単位の視覚部品（`DayBadge`, `OrnamentIcon`, `DoorFrame`）。状態の意味解釈は持たず、渡された見た目パラメータを描画する。 |
| **Molecules** | `lib/components/molecules/` | Atoms を組み合わせた意味のある操作単位（`AdventDoorCell`, `EntryDialog`, `ShareSheet`）。Ephemeral State（テキスト入力コントローラや開閉トランジション等）のみ内部で扱ってよい。 |
| **Pure View** | `lib/views/` | 画面全体のレイアウト骨格（`AdventCalendarView`）。データとイベントハンドラをすべて引数で受け取るため、`apps/widgetbook` からそのまま描画・検証できる。 |
