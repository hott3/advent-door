import 'package:design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

/// Builds the `03_Features` catalog folder.
WidgetbookFolder buildFeaturesFolder() {
  return WidgetbookFolder(
    name: '03_Features',
    children: [
      WidgetbookComponent(
        name: 'AdventCalendar',
        useCases: [
          WidgetbookUseCase(
            name: 'advent-calendar-initial',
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
            name: 'advent-calendar-in_progress',
            builder: (context) {
              final today = context.knobs.int.slider(
                label: 'today (Dec)',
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
            name: 'advent-calendar-completed',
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
