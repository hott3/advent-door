# Widgetbook Conventions — カタログ構造・命名・運用規約

本ドキュメントは `apps/widgetbook` におけるカタログ構造、Figma とコードを 1 対 1 でつなぐ命名規約、および Addon / Knobs の運用ルールを定めます。

---

## 1. 3 層カタログ構造

Widgetbook の左ナビゲーションはデザインシステムの階層と一致する 3 層構造で構成します。

1. **`01_Tokens`**
   - `Colors` / `Spacing` / `Radii` など、`ThemeExtension`（`AdventTheme`）として定義されたセマンティックトークンの一覧プレビュー。
2. **`02_Components`**
   - **`02_Components/Atoms`**: `DayBadge`, `OrnamentIcon`, `DoorFrame`
   - **`02_Components/Molecules`**: `AdventDoorCell`, `EntryDialog`, `ShareSheet`, `PwaInstallDialog`
3. **`03_Features`**
   - **`03_Features/AdventCalendar`**: アプリ固有ロジックに依存しない Pure View（`AdventCalendarView`）の画面状態バリエーション。

---

## 2. BEM × UI スタック命名規約

**「Figma の 1 レイヤー ＝ Widgetbook の 1 ユースケース」** として 1 対 1 で対応づけ、デザイナー・エンジニア・AI の間で名前だけで状態が通じるようにします。

### 命名フォーマット
- **Block / Element**: コンポーネントや画面の役割をハイフン区切り（kebab-case）で表す（例: `calendar-door`, `entry-dialog`, `advent-calendar`）。
- **Modifier（状態 / UI スタック）**: アンダースコア繋ぎの状態名（`today_unopened`, `in_progress` 等）を末尾にハイフンで連結する。
- 画面レベルの Pure View では **UI スタック**（`initial` = Empty / `in_progress` = Partial / `completed` = Ideal 等）を Modifier として採用する。

### ユースケース命名の具体例

| カタログ階層 | コンポーネント | ユースケース名 | 対応する状態・UI スタック |
| :--- | :--- | :--- | :--- |
| `02_Components/Molecules` | `AdventDoorCell` | `calendar-door-today_unopened` | 当日・未開放（強調表示） |
| `02_Components/Molecules` | `AdventDoorCell` | `calendar-door-today_registered` | 当日・登録済み（点灯オーナメント） |
| `02_Components/Molecules` | `AdventDoorCell` | `calendar-door-past_empty` | 過去日・未登録（閲覧専用・グレー） |
| `02_Components/Molecules` | `AdventDoorCell` | `calendar-door-past_registered` | 過去日・登録済み（再編集可） |
| `02_Components/Molecules` | `AdventDoorCell` | `calendar-door-future_locked` | 未来日・ロック状態 |
| `02_Components/Molecules` | `EntryDialog` | `entry-dialog-today_empty` | 当日未登録時の即保存ペースト入力 |
| `02_Components/Molecules` | `EntryDialog` | `entry-dialog-today_saved` | 登録済み（タイトル/メモ編集・削除・Xシェア導線） |
| `02_Components/Molecules` | `EntryDialog` | `entry-dialog-past_readonly` | 未開放過去日 / 未来日の閲覧専用メッセージ |
| `02_Components/Molecules` | `ShareSheet` | `share-sheet-default` | Markdown コピー / X 投稿の 2 分岐シート |
| `02_Components/Molecules` | `PwaInstallDialog` | `pwa-install-dialog-native_prompt` | ネイティブ PWA インストールプロンプト |
| `02_Components/Molecules` | `PwaInstallDialog` | `pwa-install-dialog-ios_safari` | iOS Safari 向けホーム画面追加 2 ステップ案内 |
| `03_Features/AdventCalendar` | `AdventCalendarView` | `advent-calendar-initial` | 初期状態（Empty: 0 / 25 日） |
| `03_Features/AdventCalendar` | `AdventCalendarView` | `advent-calendar-in_progress` | 進行中（Partial: 一部開封・当日あり） |
| `03_Features/AdventCalendar` | `AdventCalendarView` | `advent-calendar-completed` | 完了状態（Ideal: 全 25 日開放） |

---

## 3. Addon と Knobs の運用方針

### Addon（環境バリエーションの共通検証）
`Widgetbook.material` に `AdventTheme` を適用したうえで、以下の Addon を標準搭載します。
- **Theme Addon (`MaterialThemeAddon`)**: `AdventTheme`（ライト/ダークまたは規定テーマ）の切り替え検証。
- **DeviceFrame Addon (`DeviceFrameAddon`)**: モバイル（3〜4 列）とデスクトップ（5 列）のレスポンシブ挙動確認。
- **TextScale Addon (`TextScaleAddon`)**: OS の文字サイズ拡大時に日付バッジやダイアログがオーバーフローしないかの確認。

### Knobs（動的パラメータの検証）
- **状態遷移は UseCase で分ける**: 5 状態や UI スタック（Empty / Partial / Ideal）などの主要な見た目の違いは Knobs に隠さず、上記の通り **独立した UseCase** として左メニューに並べる（一覧性・Figma との 1 対 1 対応を優先）。
- **境界テキスト・数値は Knobs を使う**: 日付数字、長いタイトル・URL、進捗カウントなど、レイアウト崩れの境界を確認したい項目に絞って Knobs（`context.knobs.*`）を提供する。
