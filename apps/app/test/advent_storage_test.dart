import 'package:advent_door/models/advent_entry.dart';
import 'package:advent_door/services/advent_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('AdventStorageData JSON serialization', () {
    test('round-trips version 1 data with ISO date keys', () {
      const original = AdventStorageData(
        version: 1,
        entries: <String, AdventEntry>{
          '2026-12-01': AdventEntry(
            dateKey: '2026-12-01',
            url: 'https://example.com/1',
            title: 'First',
            memo: 'Note 1',
          ),
          '2026-12-02': AdventEntry(
            dateKey: '2026-12-02',
            url: 'https://example.com/2',
          ),
        },
      );

      final json = original.toJson();
      final restored = AdventStorageData.fromJson(json);

      expect(restored.version, 1);
      expect(restored, original);
    });
  });

  group('SharedPreferencesAdventStorage', () {
    setUp(() {
      SharedPreferences.setMockInitialValues(<String, Object>{});
    });

    test('returns empty AdventStorageData when storage is empty', () async {
      const storage = SharedPreferencesAdventStorage();

      final loaded = await storage.load();

      expect(loaded.version, 1);
      expect(loaded.entries, isEmpty);
    });

    test('saves and loads entries using advent_door_data_v1 key', () async {
      const storage = SharedPreferencesAdventStorage();
      const data = AdventStorageData(
        entries: <String, AdventEntry>{
          '2026-12-04': AdventEntry(
            dateKey: '2026-12-04',
            url: 'https://example.com/4',
            title: 'Day 4',
          ),
        },
      );

      await storage.save(data);
      final loaded = await storage.load();

      expect(loaded, data);
    });

    test('clears saved data', () async {
      const storage = SharedPreferencesAdventStorage();
      const data = AdventStorageData(
        entries: <String, AdventEntry>{
          '2026-12-04': AdventEntry(
            dateKey: '2026-12-04',
            url: 'https://example.com/4',
          ),
        },
      );
      await storage.save(data);

      await storage.clear();
      final loaded = await storage.load();

      expect(loaded.entries, isEmpty);
    });

    test('falls back to empty data when stored JSON is malformed', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        SharedPreferencesAdventStorage.storageKey: '{not-valid-json',
      });
      const storage = SharedPreferencesAdventStorage();

      final loaded = await storage.load();

      expect(loaded.version, 1);
      expect(loaded.entries, isEmpty);
    });
  });
}
