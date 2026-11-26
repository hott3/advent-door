import 'package:advent_door/models/advent_day_status.dart';
import 'package:advent_door/models/advent_entry.dart';
import 'package:advent_door/repositories/advent_repository.dart';
import 'package:advent_door/services/advent_clock.dart';
import 'package:advent_door/services/advent_storage.dart';
import 'package:advent_door/view_models/advent_calendar_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

class _InMemoryAdventStorage implements AdventStorage {
  _InMemoryAdventStorage([AdventStorageData? initial])
      : data = initial ?? const AdventStorageData();

  AdventStorageData data;
  int saveCount = 0;

  @override
  Future<AdventStorageData> load() async => data;

  @override
  Future<void> save(AdventStorageData newData) async {
    saveCount++;
    data = newData;
  }

  @override
  Future<void> clear() async {
    data = const AdventStorageData();
  }
}

AdventCalendarViewModel _createViewModel({
  required DateTime now,
  AdventStorageData? initialData,
  _InMemoryAdventStorage? storage,
}) {
  final effectiveStorage = storage ?? _InMemoryAdventStorage(initialData);
  final repository = AdventRepository(
    clock: AdventClock(nowProvider: () => now),
    storage: effectiveStorage,
  );
  return AdventCalendarViewModel(repository: repository);
}

void main() {
  group('AdventCalendarViewModel', () {
    test('load populates 25 days and completedCount from storage', () async {
      final viewModel = _createViewModel(
        now: DateTime(2026, 12, 3),
        initialData: const AdventStorageData(
          entries: <String, AdventEntry>{
            '2026-12-01': AdventEntry(
              dateKey: '2026-12-01',
              url: 'https://example.com/1',
            ),
          },
        ),
      );

      await viewModel.load();

      expect(viewModel.days.length, 25);
      expect(viewModel.completedCount, 1);
      expect(viewModel.days[0].status, AdventDayStatus.pastRegistered);
      expect(viewModel.days[1].status, AdventDayStatus.pastEmpty);
      expect(viewModel.days[2].status, AdventDayStatus.todayUnopened);
      expect(viewModel.days[3].status, AdventDayStatus.futureLocked);
    });

    test('saveEntry registers today door and increments completedCount', () async {
      final storage = _InMemoryAdventStorage();
      final viewModel = _createViewModel(
        now: DateTime(2026, 12, 5),
        storage: storage,
      );
      await viewModel.load();

      final saved = await viewModel.saveEntry(
        day: 5,
        url: ' https://example.com/5 ',
        title: 'Day 5',
        memo: 'Nice!',
      );

      expect(saved, isTrue);
      expect(viewModel.completedCount, 1);
      expect(viewModel.days[4].status, AdventDayStatus.todayRegistered);
      expect(viewModel.days[4].entry?.url, 'https://example.com/5');
      expect(storage.saveCount, 1);
    });

    test('saveEntry updates an already registered past door', () async {
      final viewModel = _createViewModel(
        now: DateTime(2026, 12, 5),
        initialData: const AdventStorageData(
          entries: <String, AdventEntry>{
            '2026-12-02': AdventEntry(
              dateKey: '2026-12-02',
              url: 'https://example.com/2',
            ),
          },
        ),
      );
      await viewModel.load();

      final updated = await viewModel.saveEntry(
        day: 2,
        url: 'https://example.com/2',
        title: 'Updated Title',
        memo: 'Added memo',
      );

      expect(updated, isTrue);
      expect(viewModel.completedCount, 1);
      expect(viewModel.days[1].entry?.title, 'Updated Title');
      expect(viewModel.days[1].entry?.memo, 'Added memo');
    });

    test('saveEntry rejects pastEmpty door without saving', () async {
      final storage = _InMemoryAdventStorage();
      final viewModel = _createViewModel(
        now: DateTime(2026, 12, 5),
        storage: storage,
      );
      await viewModel.load();

      final saved = await viewModel.saveEntry(
        day: 3,
        url: 'https://example.com/3',
      );

      expect(saved, isFalse);
      expect(viewModel.completedCount, 0);
      expect(storage.saveCount, 0);
    });

    test('saveEntry rejects futureLocked door without saving', () async {
      final storage = _InMemoryAdventStorage();
      final viewModel = _createViewModel(
        now: DateTime(2026, 12, 5),
        storage: storage,
      );
      await viewModel.load();

      final saved = await viewModel.saveEntry(
        day: 6,
        url: 'https://example.com/6',
      );

      expect(saved, isFalse);
      expect(viewModel.completedCount, 0);
      expect(storage.saveCount, 0);
    });

    test('deleteEntry removes registered entry and decrements completedCount',
        () async {
      final viewModel = _createViewModel(
        now: DateTime(2026, 12, 5),
        initialData: const AdventStorageData(
          entries: <String, AdventEntry>{
            '2026-12-05': AdventEntry(
              dateKey: '2026-12-05',
              url: 'https://example.com/5',
            ),
          },
        ),
      );
      await viewModel.load();

      final deleted = await viewModel.deleteEntry(5);

      expect(deleted, isTrue);
      expect(viewModel.completedCount, 0);
      expect(viewModel.days[4].status, AdventDayStatus.todayUnopened);
      expect(viewModel.days[4].entry, isNull);
    });

    test('deleteEntry rejects unopened or locked doors', () async {
      final storage = _InMemoryAdventStorage();
      final viewModel = _createViewModel(
        now: DateTime(2026, 12, 5),
        storage: storage,
      );
      await viewModel.load();

      final deleted = await viewModel.deleteEntry(5);

      expect(deleted, isFalse);
      expect(storage.saveCount, 0);
    });

    test('setDebugDate updates effectiveDate and day statuses', () async {
      final viewModel = _createViewModel(now: DateTime(2026, 12, 1));
      await viewModel.load();

      viewModel.setDebugDate(DateTime(2026, 12, 10));

      expect(viewModel.effectiveDate, DateTime(2026, 12, 10));
      expect(viewModel.days[9].status, AdventDayStatus.todayUnopened);
      expect(viewModel.days[0].status, AdventDayStatus.pastEmpty);
    });

    test('buildShareTweetUri returns null for unregistered day', () async {
      final viewModel = _createViewModel(now: DateTime(2026, 12, 5));
      await viewModel.load();

      final uri = viewModel.buildShareTweetUri(5);

      expect(uri, isNull);
    });
  });
}
