import 'package:advent_door/models/advent_day_status.dart';
import 'package:advent_door/models/advent_entry.dart';

/// Exports Advent calendar entries to Markdown and X (Twitter) Web Intent URIs.
class AdventExporter {
  const AdventExporter();

  static const int totalDays = 25;
  static const String hashTag = '#AdventDoor';

  /// Generates a 25-day Markdown reading log (Plan 2: date-heading format,
  /// unregistered days marked as `（未登録）`, no automatic Markdown URL links).
  String toMarkdown(
    Map<String, AdventEntry> entries, {
    int year = 2026,
  }) {
    final completedCount = _countCompletedDays(entries, year: year);
    final buffer = StringBuffer()
      ..writeln('# $year年 アドベントカレンダー読書ログ（達成: $completedCount / $totalDays日）');

    for (var day = 1; day <= totalDays; day++) {
      final dateKey = formatAdventDateKey(year: year, day: day);
      final entry = entries[dateKey];

      buffer
        ..writeln()
        ..writeln('## $dateKey');

      if (entry == null) {
        buffer.writeln('（未登録）');
        continue;
      }

      final title = entry.title?.trim();
      if (title != null && title.isNotEmpty) {
        buffer.writeln('- タイトル: $title');
      }
      buffer.writeln('- URL: ${entry.url}');

      final memo = entry.memo?.trim();
      if (memo != null && memo.isNotEmpty) {
        buffer.writeln('- メモ: $memo');
      }
    }

    return buffer.toString().trimRight();
  }

  /// Builds an X (Twitter) Web Intent URI for sharing a single day's entry.
  Uri buildShareTweetUri(AdventEntry entry, int day) {
    final lines = <String>['12月$day日の記事を読みました！'];

    final title = entry.title?.trim();
    if (title != null && title.isNotEmpty) {
      lines.add(title);
    }
    lines.add(entry.url);

    final memo = entry.memo?.trim();
    if (memo != null && memo.isNotEmpty) {
      lines.add(memo);
    }

    lines.add(hashTag);

    return Uri.https(
      'twitter.com',
      '/intent/tweet',
      <String, String>{'text': lines.join('\n')},
    );
  }

  int _countCompletedDays(
    Map<String, AdventEntry> entries, {
    required int year,
  }) {
    var count = 0;
    for (var day = 1; day <= totalDays; day++) {
      final dateKey = formatAdventDateKey(year: year, day: day);
      if (entries.containsKey(dateKey)) {
        count++;
      }
    }
    return count;
  }
}
