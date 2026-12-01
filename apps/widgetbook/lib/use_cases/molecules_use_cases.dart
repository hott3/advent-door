import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

/// Builds the `02_Components/Molecules` catalog folder.
WidgetbookFolder buildMoleculesFolder() {
  return WidgetbookFolder(
    name: 'Molecules',
    children: [
      WidgetbookComponent(
        name: 'AdventDoorCell',
        useCases: [
          WidgetbookUseCase(
            name: 'calendar-door-today_unopened',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: 'day',
                initialValue: 12,
                min: 1,
                max: 25,
              );
              return _CellPreviewWrapper(
                item: AdventDoorItem(
                  day: day,
                  dateKey: _dateKey(day),
                  status: AdventDoorStatus.todayUnopened,
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: 'calendar-door-today_registered',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: 'day',
                initialValue: 12,
                min: 1,
                max: 25,
              );
              final title = context.knobs.string(
                label: 'title',
                initialValue: 'Flutter × Widgetbook 実践ガイド',
              );
              return _CellPreviewWrapper(
                item: AdventDoorItem(
                  day: day,
                  dateKey: _dateKey(day),
                  status: AdventDoorStatus.todayRegistered,
                  url: 'https://example.com/articles/$day',
                  title: title,
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: 'calendar-door-past_empty',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: 'day',
                initialValue: 5,
                min: 1,
                max: 25,
              );
              return _CellPreviewWrapper(
                item: AdventDoorItem(
                  day: day,
                  dateKey: _dateKey(day),
                  status: AdventDoorStatus.pastEmpty,
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: 'calendar-door-past_registered',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: 'day',
                initialValue: 8,
                min: 1,
                max: 25,
              );
              final title = context.knobs.string(
                label: 'title',
                initialValue: 'Dart Pub workspaces 入門',
              );
              return _CellPreviewWrapper(
                item: AdventDoorItem(
                  day: day,
                  dateKey: _dateKey(day),
                  status: AdventDoorStatus.pastRegistered,
                  url: 'https://example.com/articles/$day',
                  title: title,
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: 'calendar-door-future_locked',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: 'day',
                initialValue: 20,
                min: 1,
                max: 25,
              );
              return _CellPreviewWrapper(
                item: AdventDoorItem(
                  day: day,
                  dateKey: _dateKey(day),
                  status: AdventDoorStatus.futureLocked,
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
            name: 'entry-dialog-today_empty',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: 'day',
                initialValue: 12,
                min: 1,
                max: 25,
              );
              return Center(
                child: EntryDialog(
                  item: AdventDoorItem(
                    day: day,
                    dateKey: _dateKey(day),
                    status: AdventDoorStatus.todayUnopened,
                  ),
                  onSave: (_, {title, memo}) {},
                  onClose: () {},
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: 'entry-dialog-today_saved',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: 'day',
                initialValue: 12,
                min: 1,
                max: 25,
              );
              final url = context.knobs.string(
                label: 'url',
                initialValue: 'https://zenn.dev/example/articles/advent-door',
              );
              final title = context.knobs.string(
                label: 'title',
                initialValue: 'ThemeExtension で作る1階層トークン',
              );
              final memo = context.knobs.string(
                label: 'memo',
                initialValue: 'Pure UI とビジネスロジックの分離がわかりやすい！',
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
                  onDelete: () {},
                  onShareToX: () {},
                  onClose: () {},
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: 'entry-dialog-past_readonly',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: 'day',
                initialValue: 4,
                min: 1,
                max: 25,
              );
              final isFuture = context.knobs.boolean(
                label: 'futureLocked (instead of pastEmpty)',
                initialValue: false,
              );
              return Center(
                child: EntryDialog(
                  item: AdventDoorItem(
                    day: day,
                    dateKey: _dateKey(day),
                    status: isFuture
                        ? AdventDoorStatus.futureLocked
                        : AdventDoorStatus.pastEmpty,
                  ),
                  onClose: () {},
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
            name: 'share-sheet-default',
            builder: (context) {
              final openedCount = context.knobs.int.slider(
                label: 'openedCount',
                initialValue: 7,
                min: 0,
                max: 25,
              );
              final canShareTodayToX = context.knobs.boolean(
                label: 'canShareTodayToX',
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
            name: 'pwa-install-dialog-native_prompt',
            builder: (context) {
              return Center(
                child: PwaInstallDialog(
                  mode: PwaInstallGuideMode.nativePrompt,
                  onInstall: () {},
                  onClose: () {},
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: 'pwa-install-dialog-ios_safari',
            builder: (context) {
              return Center(
                child: PwaInstallDialog(
                  mode: PwaInstallGuideMode.iosSafariGuide,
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
  const _CellPreviewWrapper({required this.item});

  final AdventDoorItem item;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 148,
        height: 156,
        child: AdventDoorCell(
          item: item,
          onTap: () {},
        ),
      ),
    );
  }
}

String _dateKey(int day) => '2026-12-${day.toString().padLeft(2, '0')}';
