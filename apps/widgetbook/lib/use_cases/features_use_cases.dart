import 'package:design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

/// Builds the `04_Features` catalog folder.
///
/// 命名規約（`design-system-architecture` P5）: `{機能}__{画面}-{状態}__{修飾}`
///
/// Stitch デザインとの 1 対 1 対応表（P2）:
/// - `calendar__AdventCalendarView-partial__with-inspector`
///   ↔ Stitch `screen_light.html` / `screen_dark.html`（Active Day Inspector + 5x5 グリッド）
/// - `calendar__AdventCalendarView-empty` ↔ 初期状態（Empty: 0/25、デザイン: なし）
/// - `calendar__AdventCalendarView-partial` ↔ 進行中・モーダル運用（Partial、現行アプリ互換）
/// - `calendar__AdventCalendarView-ideal` ↔ 全日完了状態（Ideal: 25/25、デザイン: なし）
WidgetbookFolder buildFeaturesFolder() {
  return WidgetbookFolder(
    name: '04_Features',
    children: [
      WidgetbookComponent(
        name: 'AdventCalendar',
        useCases: [
          WidgetbookUseCase(
            name: 'calendar__AdventCalendarView-partial__with-inspector',
            builder: (context) {
              final today = context.knobs.int.slider(
                label: '今日の日付（today）',
                initialValue: 5,
                min: 2,
                max: 24,
              );
              final items = _buildStitchExactItems(today: today);
              final openedCount =
                  items.where((item) => item.status.isOpened).length;
              final selectedItem = items[today - 1];
              return AdventCalendarView(
                items: items,
                openedCount: openedCount,
                selectedItem: selectedItem,
                onDoorTap: (_) {},
                onShareTap: () {},
                onSaveSelected: (_, {title, memo}) {},
                onEditSelected: () {},
                onOpenSelected: () {},
              );
            },
          ),
          WidgetbookUseCase(
            name: 'calendar__AdventCalendarView-empty',
            builder: (context) {
              final items = _buildInitialItems();
              return AdventCalendarView(
                items: items,
                openedCount: 0,
                onDoorTap: (_) {},
                onShareTap: () {},
              );
            },
          ),
          WidgetbookUseCase(
            name: 'calendar__AdventCalendarView-partial',
            builder: (context) {
              final today = context.knobs.int.slider(
                label: '今日の日付（today）',
                initialValue: 12,
                min: 2,
                max: 24,
              );
              final items = _buildInProgressItems(today: today);
              final openedCount =
                  items.where((item) => item.status.isOpened).length;
              return AdventCalendarView(
                items: items,
                openedCount: openedCount,
                onDoorTap: (_) {},
                onShareTap: () {},
              );
            },
          ),
          WidgetbookUseCase(
            name: 'calendar__AdventCalendarView-ideal',
            builder: (context) {
              final items = _buildCompletedItems();
              return AdventCalendarView(
                items: items,
                openedCount: 25,
                onDoorTap: (_) {},
                onShareTap: () {},
              );
            },
          ),
        ],
      ),
    ],
  );
}

List<AdventDoorItem> _buildInitialItems() {
  return List.generate(25, (index) {
    final day = index + 1;
    return AdventDoorItem(
      day: day,
      dateKey: _dateKey(day),
      status: day == 1
          ? AdventDoorStatus.todayUnopened
          : AdventDoorStatus.futureLocked,
    );
  });
}

List<AdventDoorItem> _buildStitchExactItems({required int today}) {
  return List.generate(25, (index) {
    final day = index + 1;
    if (day == today) {
      return AdventDoorItem(
        day: day,
        dateKey: _dateKey(day),
        status: AdventDoorStatus.todayUnopened,
      );
    }
    if (day > today) {
      return AdventDoorItem(
        day: day,
        dateKey: _dateKey(day),
        status: AdventDoorStatus.futureLocked,
      );
    }
    return AdventDoorItem(
      day: day,
      dateKey: _dateKey(day),
      status: AdventDoorStatus.pastRegistered,
      url: 'https://zenn.dev/design-craft/articles/day-$day',
      title: '12月$day日のお気に入り記事',
    );
  });
}

List<AdventDoorItem> _buildInProgressItems({required int today}) {
  return List.generate(25, (index) {
    final day = index + 1;
    if (day == today) {
      return AdventDoorItem(
        day: day,
        dateKey: _dateKey(day),
        status: AdventDoorStatus.todayUnopened,
      );
    }
    if (day > today) {
      return AdventDoorItem(
        day: day,
        dateKey: _dateKey(day),
        status: AdventDoorStatus.futureLocked,
      );
    }
    final isRegistered = day % 3 != 0;
    return AdventDoorItem(
      day: day,
      dateKey: _dateKey(day),
      status: isRegistered
          ? AdventDoorStatus.pastRegistered
          : AdventDoorStatus.pastEmpty,
      url: isRegistered ? 'https://example.com/advent/$day' : null,
      title: isRegistered ? '12月$day日の記事メモ' : null,
    );
  });
}

List<AdventDoorItem> _buildCompletedItems() {
  return List.generate(25, (index) {
    final day = index + 1;
    final isToday = day == 25;
    return AdventDoorItem(
      day: day,
      dateKey: _dateKey(day),
      status: isToday
          ? AdventDoorStatus.todayRegistered
          : AdventDoorStatus.pastRegistered,
      url: 'https://example.com/advent/$day',
      title: '12月$day日の記事',
    );
  });
}

String _dateKey(int day) => '2026-12-${day.toString().padLeft(2, '0')}';
