import 'package:advent_door/models/advent_day_status.dart';
import 'package:advent_door/models/advent_entry.dart';
import 'package:advent_door/services/advent_clock.dart';
import 'package:advent_door/services/advent_exporter.dart';
import 'package:advent_door/services/advent_storage.dart';

/// Aggregates [AdventClock], [AdventStorage], and [AdventExporter] as the
/// single Data Layer entry point for ViewModels.
class AdventRepository {
  AdventRepository({
    required AdventClock clock,
    required AdventStorage storage,
    AdventExporter exporter = const AdventExporter(),
  })  : _clock = clock,
        _storage = storage,
        _exporter = exporter;

  final AdventClock _clock;
  final AdventStorage _storage;
  final AdventExporter _exporter;

  DateTime getEffectiveDate() => _clock.currentEffectiveDate();

  DateTime? get debugDate => _clock.debugDate;

  void setDebugDate(DateTime date) => _clock.setDebugDate(date);

  void clearDebugDate() => _clock.clearDebugDate();

  Future<AdventStorageData> loadData() => _storage.load();

  Future<void> saveData(AdventStorageData data) => _storage.save(data);

  Future<void> clearData() => _storage.clear();

  AdventDayStatus getDayStatus({
    required int day,
    required Map<String, AdventEntry> entries,
    DateTime? effectiveDate,
  }) {
    final targetDate = effectiveDate ?? _clock.currentEffectiveDate();
    final dateKey = formatAdventDateKey(year: targetDate.year, day: day);
    return resolveAdventDayStatus(
      day: day,
      effectiveTodayDay: targetDate.day,
      isRegistered: entries.containsKey(dateKey),
    );
  }

  String exportMarkdown(
    Map<String, AdventEntry> entries, {
    int? year,
  }) {
    final targetYear = year ?? _clock.currentEffectiveDate().year;
    return _exporter.toMarkdown(entries, year: targetYear);
  }

  Uri buildShareTweetUri(AdventEntry entry, int day) {
    return _exporter.buildShareTweetUri(entry, day);
  }
}
