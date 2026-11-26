import 'package:advent_door/models/advent_entry.dart';
import 'package:advent_door/services/advent_exporter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AdventExporter.toMarkdown', () {
    test('formats header with completed count and 25 date headings', () {
      const exporter = AdventExporter();
      final entries = <String, AdventEntry>{
        '2026-12-01': const AdventEntry(
          dateKey: '2026-12-01',
          url: 'https://example.com/day1',
          title: 'Day 1 Article',
          memo: 'Great read!',
        ),
        '2026-12-03': const AdventEntry(
          dateKey: '2026-12-03',
          url: 'https://example.com/day3',
        ),
      };

      final markdown = exporter.toMarkdown(entries, year: 2026);

      expect(
        markdown,
        startsWith('# 2026年 アドベントカレンダー読書ログ（達成: 2 / 25日）'),
      );
      expect(markdown, contains('## 2026-12-01\n- タイトル: Day 1 Article\n- URL: https://example.com/day1\n- メモ: Great read!'));
      expect(markdown, contains('## 2026-12-02\n（未登録）'));
      expect(markdown, contains('## 2026-12-03\n- URL: https://example.com/day3'));
      expect(markdown, contains('## 2026-12-25\n（未登録）'));
      expect(markdown, isNot(contains('[Day 1 Article](https://example.com/day1)')));
    });

    test('marks all 25 days as unregistered when entries map is empty', () {
      const exporter = AdventExporter();

      final markdown = exporter.toMarkdown(const <String, AdventEntry>{});

      expect(
        markdown,
        startsWith('# 2026年 アドベントカレンダー読書ログ（達成: 0 / 25日）'),
      );
      expect('（未登録）'.allMatches(markdown).length, 25);
    });
  });

  group('AdventExporter.buildShareTweetUri', () {
    test('builds X Web Intent URI with title, url, memo, and hashtag', () {
      const exporter = AdventExporter();
      const entry = AdventEntry(
        dateKey: '2026-12-05',
        url: 'https://example.com/article',
        title: 'Flutter Architecture',
        memo: 'Simple and clean.',
      );

      final uri = exporter.buildShareTweetUri(entry, 5);

      expect(uri.scheme, 'https');
      expect(uri.host, 'twitter.com');
      expect(uri.path, '/intent/tweet');
      expect(
        uri.queryParameters['text'],
        '12月5日の記事を読みました！\nFlutter Architecture\nhttps://example.com/article\nSimple and clean.\n#AdventDoor',
      );
    });

    test('omits blank optional title and memo from tweet text', () {
      const exporter = AdventExporter();
      const entry = AdventEntry(
        dateKey: '2026-12-12',
        url: 'https://example.com/day12',
        title: '   ',
        memo: null,
      );

      final uri = exporter.buildShareTweetUri(entry, 12);

      expect(
        uri.queryParameters['text'],
        '12月12日の記事を読みました！\nhttps://example.com/day12\n#AdventDoor',
      );
    });
  });
}
