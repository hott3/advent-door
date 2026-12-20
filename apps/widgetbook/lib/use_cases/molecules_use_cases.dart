import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

/// Builds the `03_Components/Molecules` catalog folder.
///
/// Stitch デザインとの対応表（P2）:
/// - `AdventDoorCell` ↔ Stitch オーナメントグリッドの個別セル（5状態＋選択状態）
/// - `DayInspectorCard` ↔ Stitch `screen_light.html` / `screen_dark.html` 上部の Active Day Inspector Card
/// - `EntryDialog` ↔ Stitch `Card` + `Input Field` + `Button`（ダイアログ単体検証用）
/// - `ShareSheet` / `PwaInstallDialog` ↔ アプリ補助シート・ダイアログ（デザイン: なし）
WidgetbookFolder buildMoleculesFolder() {
  return WidgetbookFolder(
    name: 'Molecules',
    children: [
      WidgetbookComponent(
        name: 'AdventDoorCell',
        useCases: [
          WidgetbookUseCase(
            name: '① 操作できる使用例（interactive）',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: '日付（day）',
                initialValue: 5,
                min: 1,
                max: 25,
              );
              final status = context.knobs.object.dropdown<AdventDoorStatus>(
                label: '扉の状態（status）',
                options: AdventDoorStatus.values,
                labelBuilder: (value) => value.name,
              );
              final isSelected = context.knobs.boolean(
                label: '選択状態（isSelected）',
                initialValue: false,
              );
              final variant = context.knobs.object.dropdown<AdventDoorCellVariant>(
                label: '表示バリアント（variant）',
                options: AdventDoorCellVariant.values,
                initialOption: AdventDoorCellVariant.ornament,
                labelBuilder: (value) => value.name,
              );
              final title = context.knobs.string(
                label: '記事タイトル（title）',
                initialValue: 'CSS Subgridで揃えるカード設計',
              );

              return _CellPreviewWrapper(
                isSelected: isSelected,
                variant: variant,
                item: AdventDoorItem(
                  day: day,
                  dateKey: _dateKey(day),
                  status: status,
                  url: status.isOpened
                      ? 'https://zenn.dev/example/articles/$day'
                      : null,
                  title: status.isOpened ? title : null,
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: '② 見え方の一覧（all-states）',
            builder: (context) {
              final spacing = Theme.of(context).adventSpacing;
              final samples = <(String, AdventDoorItem, bool)>[
                (
                  '当日・未登録 (todayUnopened)',
                  AdventDoorItem(
                    day: 5,
                    dateKey: _dateKey(5),
                    status: AdventDoorStatus.todayUnopened,
                  ),
                  false,
                ),
                (
                  '当日・選択中 (isSelected: true)',
                  AdventDoorItem(
                    day: 5,
                    dateKey: _dateKey(5),
                    status: AdventDoorStatus.todayUnopened,
                  ),
                  true,
                ),
                (
                  '当日・登録済み (todayRegistered)',
                  AdventDoorItem(
                    day: 5,
                    dateKey: _dateKey(5),
                    status: AdventDoorStatus.todayRegistered,
                    url: 'https://zenn.dev/example/5',
                    title: 'Flutter × Widgetbook 実践',
                  ),
                  false,
                ),
                (
                  '過去・登録済み (pastRegistered)',
                  AdventDoorItem(
                    day: 1,
                    dateKey: _dateKey(1),
                    status: AdventDoorStatus.pastRegistered,
                    url: 'https://zenn.dev/example/1',
                    title: 'ThemeExtension 入門',
                  ),
                  false,
                ),
                (
                  '過去・未登録 (pastEmpty)',
                  AdventDoorItem(
                    day: 3,
                    dateKey: _dateKey(3),
                    status: AdventDoorStatus.pastEmpty,
                  ),
                  false,
                ),
                (
                  '未来・ロック (futureLocked)',
                  AdventDoorItem(
                    day: 24,
                    dateKey: _dateKey(24),
                    status: AdventDoorStatus.futureLocked,
                  ),
                  false,
                ),
              ];

              return SingleChildScrollView(
                padding: EdgeInsets.all(spacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Stitch 1:1 オーナメント型（variant: ornament）',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    SizedBox(height: spacing.md),
                    Wrap(
                      spacing: spacing.lg,
                      runSpacing: spacing.lg,
                      children: [
                        for (final (label, item, isSelected) in samples)
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 76,
                                height: 76,
                                child: AdventDoorCell(
                                  item: item,
                                  isSelected: isSelected,
                                  variant: AdventDoorCellVariant.ornament,
                                  onTap: () {},
                                ),
                              ),
                              SizedBox(height: spacing.xs),
                              Text(
                                label,
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                      ],
                    ),
                    SizedBox(height: spacing.lg),
                    Text(
                      '既存カード型（variant: card）',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    SizedBox(height: spacing.md),
                    Wrap(
                      spacing: spacing.md,
                      runSpacing: spacing.lg,
                      children: [
                        for (final (label, item, isSelected) in samples)
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 144,
                                height: 148,
                                child: AdventDoorCell(
                                  item: item,
                                  isSelected: isSelected,
                                  onTap: () {},
                                ),
                              ),
                              SizedBox(height: spacing.xs),
                              Text(
                                label,
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: '③ 引数の挙動確認（edge-cases）',
            builder: (context) {
              final spacing = Theme.of(context).adventSpacing;
              return Center(
                child: Wrap(
                  spacing: spacing.md,
                  runSpacing: spacing.md,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 144,
                          height: 148,
                          child: AdventDoorCell(
                            item: AdventDoorItem(
                              day: 12,
                              dateKey: _dateKey(12),
                              status: AdventDoorStatus.pastRegistered,
                              url: 'https://zenn.dev/example/long-url',
                              title:
                                  '非常に長い記事タイトルが入った場合でも1行で綺麗に省略されることを確認するためのテスト文言',
                            ),
                            onTap: () {},
                          ),
                        ),
                        SizedBox(height: spacing.xs),
                        Text('長文タイトル省略',
                            style: Theme.of(context).textTheme.labelSmall,),
                      ],
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 144,
                          height: 148,
                          child: AdventDoorCell(
                            item: AdventDoorItem(
                              day: 12,
                              dateKey: _dateKey(12),
                              status: AdventDoorStatus.pastRegistered,
                              url: 'https://zenn.dev/example/fallback-url',
                            ),
                            onTap: () {},
                          ),
                        ),
                        SizedBox(height: spacing.xs),
                        Text('title 未指定（URL フォールバック）',
                            style: Theme.of(context).textTheme.labelSmall,),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'DayInspectorCard',
        useCases: [
          WidgetbookUseCase(
            name: '① 操作できる使用例（interactive）',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: '日付（day）',
                initialValue: 5,
                min: 1,
                max: 25,
              );
              final status = context.knobs.object.dropdown<AdventDoorStatus>(
                label: '扉の状態（status）',
                options: AdventDoorStatus.values,
                labelBuilder: (value) => value.name,
              );
              final title = context.knobs.string(
                label: '記事タイトル（title）',
                initialValue: 'CSS Subgridで揃えるカードレイアウト実践',
              );
              final memo = context.knobs.string(
                label: 'ひとこと感想（memo）',
                initialValue: '実務でそのまま使えるコード例がわかりやすかった。',
              );

              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: Padding(
                    padding: EdgeInsets.all(
                      Theme.of(context).adventSpacing.pageMargin,
                    ),
                    child: DayInspectorCard(
                      item: AdventDoorItem(
                        day: day,
                        dateKey: _dateKey(day),
                        status: status,
                        url: status.isOpened
                            ? 'https://zenn.dev/design-craft/articles/subgrid'
                            : null,
                        title: status.isOpened ? title : null,
                        memo: status.isOpened ? memo : null,
                      ),
                      onSave: (_, {title, memo}) {},
                      onEditTap: () {},
                      onOpenArticleTap: () {},
                    ),
                  ),
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: '② 見え方の一覧（form-vs-saved）',
            builder: (context) {
              final spacing = Theme.of(context).adventSpacing;
              return SingleChildScrollView(
                padding: EdgeInsets.all(spacing.lg),
                child: Wrap(
                  spacing: spacing.lg,
                  runSpacing: spacing.lg,
                  children: [
                    SizedBox(
                      width: 360,
                      child: DayInspectorCard(
                        item: AdventDoorItem(
                          day: 5,
                          dateKey: _dateKey(5),
                          status: AdventDoorStatus.todayUnopened,
                        ),
                        onSave: (_, {title, memo}) {},
                      ),
                    ),
                    SizedBox(
                      width: 360,
                      child: DayInspectorCard(
                        item: AdventDoorItem(
                          day: 1,
                          dateKey: _dateKey(1),
                          status: AdventDoorStatus.pastRegistered,
                          url: 'https://zenn.dev/design-craft/articles/focus',
                          title: 'CSS Subgridで揃えるカードレイアウト実践',
                          memo: '実務でそのまま使えるコード例がわかりやすかった。',
                        ),
                        onEditTap: () {},
                        onOpenArticleTap: () {},
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'EntryDialog',
        useCases: [
          WidgetbookUseCase(
            name: '① 操作できる使用例（登録済み編集）',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: '日付（day）',
                initialValue: 12,
                min: 1,
                max: 25,
              );
              final url = context.knobs.string(
                label: '記事URL（url）',
                initialValue: 'https://zenn.dev/example/articles/advent-door',
              );
              final title = context.knobs.string(
                label: '記事タイトル（title）',
                initialValue: 'ThemeExtension で作る1階層トークン',
              );
              final memo = context.knobs.string(
                label: 'ひとこと感想（memo）',
                initialValue: 'Pure UI とビジネスロジックの分離がわかりやすい！',
              );
              final showDelete = context.knobs.boolean(
                label: '削除ボタン表示（onDelete）',
                initialValue: true,
              );
              final showShare = context.knobs.boolean(
                label: 'Xシェア表示（onShareToX）',
                initialValue: true,
              );

              return Center(
                child: EntryDialog(
                  item: AdventDoorItem(
                    day: day,
                    dateKey: _dateKey(day),
                    status: AdventDoorStatus.todayRegistered,
                    url: url,
                    title: title,
                    memo: memo,
                  ),
                  onSave: (_, {title, memo}) {},
                  onDelete: showDelete ? () {} : null,
                  onShareToX: showShare ? () {} : null,
                  onClose: () {},
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: '② 見え方の一覧（3状態比較）',
            builder: (context) {
              final spacing = Theme.of(context).adventSpacing;
              return SingleChildScrollView(
                padding: EdgeInsets.all(spacing.lg),
                child: Wrap(
                  spacing: spacing.md,
                  runSpacing: spacing.md,
                  children: [
                    EntryDialog(
                      item: AdventDoorItem(
                        day: 5,
                        dateKey: _dateKey(5),
                        status: AdventDoorStatus.todayUnopened,
                      ),
                      onSave: (_, {title, memo}) {},
                      onClose: () {},
                    ),
                    EntryDialog(
                      item: AdventDoorItem(
                        day: 4,
                        dateKey: _dateKey(4),
                        status: AdventDoorStatus.pastEmpty,
                      ),
                      onClose: () {},
                    ),
                    EntryDialog(
                      item: AdventDoorItem(
                        day: 24,
                        dateKey: _dateKey(24),
                        status: AdventDoorStatus.futureLocked,
                      ),
                      onClose: () {},
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'ShareSheet',
        useCases: [
          WidgetbookUseCase(
            name: '① 操作できる使用例（interactive）',
            builder: (context) {
              final openedCount = context.knobs.int.slider(
                label: '開封済み日数（openedCount）',
                initialValue: 7,
                min: 0,
                max: 25,
              );
              final canShareTodayToX = context.knobs.boolean(
                label: '当日Xシェア可能（canShareTodayToX）',
                initialValue: true,
              );

              return Align(
                alignment: Alignment.bottomCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: ShareSheet(
                    openedCount: openedCount,
                    canShareTodayToX: canShareTodayToX,
                    onCopyMarkdown: () {},
                    onShareTodayToX: () {},
                  ),
                ),
              );
            },
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'PwaInstallDialog',
        useCases: [
          WidgetbookUseCase(
            name: '① 操作できる使用例（interactive）',
            builder: (context) {
              final mode = context.knobs.object.dropdown<PwaInstallGuideMode>(
                label: '案内モード（mode）',
                options: PwaInstallGuideMode.values,
                labelBuilder: (value) => value.name,
              );
              return Center(
                child: PwaInstallDialog(
                  mode: mode,
                  onInstall: () {},
                  onClose: () {},
                ),
              );
            },
          ),
        ],
      ),
    ],
  );
}

class _CellPreviewWrapper extends StatelessWidget {
  const _CellPreviewWrapper({
    required this.item,
    this.isSelected = false,
    this.variant = AdventDoorCellVariant.card,
  });

  final AdventDoorItem item;
  final bool isSelected;
  final AdventDoorCellVariant variant;

  @override
  Widget build(BuildContext context) {
    final isOrnament = variant == AdventDoorCellVariant.ornament;
    return Center(
      child: SizedBox(
        width: isOrnament ? 84 : 148,
        height: isOrnament ? 84 : 156,
        child: AdventDoorCell(
          item: item,
          isSelected: isSelected,
          variant: variant,
          onTap: () {},
        ),
      ),
    );
  }
}

String _dateKey(int day) => '2026-12-${day.toString().padLeft(2, '0')}';
