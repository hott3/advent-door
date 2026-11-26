# advent-door

**「書く人」ではなく「読む人」のためのアドベントカレンダー Flutter Web アプリ**

毎日 1 つずつ記事を読む楽しみを、クリスマス・オーナメントと扉の開閉体験とともに記録・振り返りできる Web アプリです。外部バックエンドを持たず、`LocalStorage`（`SharedPreferences`）と GitHub Pages だけで動作します。

---

## 公開 URL（GitHub Pages）

- **本番アプリ (`apps/app`)**: https://hott3.github.io/advent-door/
- **Widgetbook カタログ (`apps/widgetbook`)**: https://hott3.github.io/advent-door/widgetbook/

---

## 上位目的（なぜこの構成で作るのか）

`advent-door` は単なる 2 日間のデモアプリ制作ではなく、以下 3 つの目的をつなぐリファレンス実装として設計しています。

1. **Flutter × Figma × Widgetbook で「デザイン要素のつながり」を見える化する知見の実践**
   `ThemeExtension`（Tokens）→ `Atoms / Molecules / Pure View`（純粋 UI 部品）→ `Widgetbook`（BEM × UI スタック命名）というデザイン要素のつながりを、パッケージ境界・コード・公開カタログから直感的に辿れる構造にしています。
2. **デザインシステムをみんなの手元に届ける AI スキル化の実践**
   AI による実装高速化で生じがちな「間の契約（SSOT）不足」を防ぐため、ドキュメント（`README.md` / `DESIGN.md` / `docs/`）・静的解析（`analysis_options.yaml`）・パッケージ境界・Widgetbook による **デザインハーネス基盤** を最小構成で備えています。
3. **2 日間 MVP として破綻しない公開体験**
   バックエンドレス構成で誰でも即座にブラウザ上で触れる 2 経路デプロイ（本体 `/` と Widgetbook `/widgetbook/`）を実現しています。

---

## ワークスペース構成（Dart Pub workspaces）

Melos を使わず、Dart 3.6+ の `workspace` 機能で 3 パッケージを管理し、依存境界を物理的に防衛しています。

| パッケージ | パス | 役割 | 主な依存先 |
| :--- | :--- | :--- | :--- |
| `advent_door` | [`apps/app/`](apps/app/) | 本番 Flutter Web アプリ（App Architecture: View / ViewModel / Repository / Service） | `design_system`, `shared_preferences`, `url_launcher` |
| `advent_door_widgetbook` | [`apps/widgetbook/`](apps/widgetbook/) | デザインシステム専用の Widgetbook カタログ（`apps/app` へは無依存） | `design_system`, `widgetbook` |
| `design_system` | [`packages/design_system/`](packages/design_system/) | `ThemeExtension` トークン + Atoms / Molecules / Pure View（外部依存・業務ロジックゼロ） | `flutter` SDK のみ |

---

## ローカル開発コマンド

### 1. 依存関係の解決（ルートで実行）

```bash
flutter pub get
```

### 2. ローカル起動（Chrome）

```bash
# 本番アプリ
cd apps/app && flutter run -d chrome

# Widgetbook カタログ
cd apps/widgetbook && flutter run -d chrome
```

### 3. 静的解析・テスト（パッケージ単位で実行）

```bash
# 静的解析
cd packages/design_system && flutter analyze
cd apps/app && flutter analyze
cd apps/widgetbook && flutter analyze

# テスト
cd packages/design_system && flutter test
cd apps/app && flutter test
```

### 4. GitHub Pages 向け 2 経路 Web ビルド

GitHub Pages のサブパス配信で真っ白画面になるのを防ぐため、`--base-href` を必ず指定します。

```bash
# 本番アプリ (/advent-door/)
cd apps/app && flutter build web --release --base-href "/advent-door/"

# Widgetbook (/advent-door/widgetbook/)
cd apps/widgetbook && flutter build web --release --base-href "/advent-door/widgetbook/"
```

---

## ドキュメント索引（4 層デザインハーネス）

人間も AI エージェントも迷わず設計意図と制約を参照できるよう、以下の役割でドキュメントを分離しています。

- [`DESIGN.md`](DESIGN.md): 体験方針、1 階層セマンティックトークン設計（`ThemeExtension`）、Pure UI 原則
- [`docs/architecture.md`](docs/architecture.md): Pub workspaces 依存境界、App Architecture、Riverpod / Melos 初期非導入の判断基準、テスト設計方針
- [`docs/widgetbook-conventions.md`](docs/widgetbook-conventions.md): 3 層カタログ構造、BEM × UI スタック命名規約、Addon / Knobs 運用方針
- [`analysis_options.yaml`](analysis_options.yaml) & [`.github/workflows/deploy.yml`](.github/workflows/deploy.yml): 静的解析ルールと 2 経路自動検証・公開 CI
