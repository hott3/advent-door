import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _wrapWithTheme(Widget child) {
  return MaterialApp(
    theme: AdventTheme.themeData(),
    home: Scaffold(body: child),
  );
}

void main() {
  group('AdventDoorCell', () {
    testWidgets('displays TODAY badge and propagates tap when todayUnopened', (
      tester,
    ) async {
      // Given
      var tapped = false;
      const item = AdventDoorItem(
        day: 5,
        dateKey: '2026-12-05',
        status: AdventDoorStatus.todayUnopened,
      );

      await tester.pumpWidget(
        _wrapWithTheme(
          SizedBox(
            width: 140,
            height: 140,
            child: AdventDoorCell(
              item: item,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      // When
      await tester.tap(find.byType(AdventDoorCell));
      await tester.pump();

      // Then
      expect(find.text('5'), findsOneWidget);
      expect(find.text('TODAY'), findsOneWidget);
      expect(tapped, isTrue);
    });

    testWidgets('displays entry title when pastRegistered', (tester) async {
      // Given
      const item = AdventDoorItem(
        day: 3,
        dateKey: '2026-12-03',
        status: AdventDoorStatus.pastRegistered,
        url: 'https://example.com/article',
        title: 'Flutter Design System',
      );

      // When
      await tester.pumpWidget(
        _wrapWithTheme(
          const SizedBox(
            width: 140,
            height: 140,
            child: AdventDoorCell(item: item),
          ),
        ),
      );

      // Then
      expect(find.text('3'), findsOneWidget);
      expect(find.text('Flutter Design System'), findsOneWidget);
      expect(find.text('TODAY'), findsNothing);
    });

    testWidgets('displays lock icon when futureLocked', (tester) async {
      // Given
      const item = AdventDoorItem(
        day: 25,
        dateKey: '2026-12-25',
        status: AdventDoorStatus.futureLocked,
      );

      // When
      await tester.pumpWidget(
        _wrapWithTheme(
          const SizedBox(
            width: 140,
            height: 140,
            child: AdventDoorCell(item: item),
          ),
        ),
      );

      // Then
      expect(find.text('25'), findsOneWidget);
      expect(find.byIcon(Icons.lock_outline_rounded), findsOneWidget);
    });
  });

  group('EntryDialog', () {
    testWidgets(
      'auto-saves immediately on paste/input without a save button when todayUnopened',
      (tester) async {
        // Given
        String? savedUrl;
        const item = AdventDoorItem(
          day: 10,
          dateKey: '2026-12-10',
          status: AdventDoorStatus.todayUnopened,
        );

        await tester.pumpWidget(
          _wrapWithTheme(
            EntryDialog(
              item: item,
              onSave: (url, {title, memo}) => savedUrl = url,
            ),
          ),
        );

        // Then: no Save/Done button is rendered
        expect(find.text('保存'), findsNothing);

        // When: user pastes/enters a URL
        await tester.enterText(
          find.byType(TextField),
          'https://flutter.dev/docs',
        );
        await tester.pump();

        // Then: onSave is invoked immediately with trimmed input
        expect(savedUrl, 'https://flutter.dev/docs');
      },
    );

    testWidgets(
      'invokes onSave, onDelete, and onShareToX when todayRegistered',
      (tester) async {
        // Given
        String? savedUrl;
        String? savedTitle;
        String? savedMemo;
        var deleted = false;
        var sharedToX = false;

        const item = AdventDoorItem(
          day: 10,
          dateKey: '2026-12-10',
          status: AdventDoorStatus.todayRegistered,
          url: 'https://flutter.dev',
          title: 'Initial Title',
          memo: 'Initial Memo',
        );

        await tester.pumpWidget(
          _wrapWithTheme(
            EntryDialog(
              item: item,
              onSave: (url, {title, memo}) {
                savedUrl = url;
                savedTitle = title;
                savedMemo = memo;
              },
              onDelete: () => deleted = true,
              onShareToX: () => sharedToX = true,
            ),
          ),
        );

        // When: editing title and tapping Save
        final textFields = find.byType(TextField);
        await tester.enterText(textFields.at(1), 'Updated Title');
        await tester.enterText(textFields.at(2), 'Updated Memo');
        await tester.tap(find.text('保存'));
        await tester.pump();

        // Then
        expect(savedUrl, 'https://flutter.dev');
        expect(savedTitle, 'Updated Title');
        expect(savedMemo, 'Updated Memo');

        // When: tapping X share and Delete
        await tester.tap(find.text('Xでシェア'));
        await tester.tap(find.text('削除'));
        await tester.pump();

        // Then
        expect(sharedToX, isTrue);
        expect(deleted, isTrue);
      },
    );

    testWidgets(
      'displays read-only notice without text inputs when pastEmpty or futureLocked',
      (tester) async {
        // Given
        const pastEmptyItem = AdventDoorItem(
          day: 2,
          dateKey: '2026-12-02',
          status: AdventDoorStatus.pastEmpty,
        );

        // When
        await tester.pumpWidget(
          _wrapWithTheme(const EntryDialog(item: pastEmptyItem)),
        );

        // Then
        expect(find.byType(TextField), findsNothing);
        expect(find.textContaining('未開放のまま過ぎました'), findsOneWidget);

        // Given
        const futureLockedItem = AdventDoorItem(
          day: 24,
          dateKey: '2026-12-24',
          status: AdventDoorStatus.futureLocked,
        );

        // When
        await tester.pumpWidget(
          _wrapWithTheme(const EntryDialog(item: futureLockedItem)),
        );

        // Then
        expect(find.byType(TextField), findsNothing);
        expect(find.textContaining('まだ閉じられています'), findsOneWidget);
      },
    );
  });

  group('ShareSheet', () {
    testWidgets('invokes both markdown copy and X share callbacks', (
      tester,
    ) async {
      // Given
      var copiedMarkdown = false;
      var sharedToX = false;

      await tester.pumpWidget(
        _wrapWithTheme(
          ShareSheet(
            openedCount: 3,
            onCopyMarkdown: () => copiedMarkdown = true,
            onShareTodayToX: () => sharedToX = true,
          ),
        ),
      );

      // When
      await tester.tap(find.text('Markdownをクリップボードにコピー'));
      await tester.tap(find.text('今日の記録をXに投稿'));
      await tester.pump();

      // Then
      expect(find.text('3 / 25 日オープン'), findsOneWidget);
      expect(copiedMarkdown, isTrue);
      expect(sharedToX, isTrue);
    });

    testWidgets('disables X share callback when canShareTodayToX is false', (
      tester,
    ) async {
      // Given
      var sharedToX = false;

      await tester.pumpWidget(
        _wrapWithTheme(
          ShareSheet(
            openedCount: 0,
            canShareTodayToX: false,
            onShareTodayToX: () => sharedToX = true,
          ),
        ),
      );

      // When
      await tester.tap(find.text('今日の記録をXに投稿'));
      await tester.pump();

      // Then
      expect(sharedToX, isFalse);
      expect(find.text('今日の扉を登録すると投稿できます'), findsOneWidget);
    });
  });

  group('AdventCalendarView', () {
    testWidgets(
      'renders 25-day grid, progress header, and fires door and share callbacks',
      (tester) async {
        // Given
        AdventDoorItem? tappedItem;
        var shareTapped = false;
        final items = List.generate(25, (index) {
          final day = index + 1;
          final dateKey = '2026-12-${day.toString().padLeft(2, '0')}';
          return AdventDoorItem(
            day: day,
            dateKey: dateKey,
            status: day <= 3
                ? AdventDoorStatus.pastRegistered
                : (day == 4
                    ? AdventDoorStatus.todayUnopened
                    : AdventDoorStatus.futureLocked),
            url: day <= 3 ? 'https://example.com/$day' : null,
          );
        });

        await tester.pumpWidget(
          _wrapWithTheme(
            AdventCalendarView(
              items: items,
              openedCount: 3,
              onDoorTap: (item) => tappedItem = item,
              onShareTap: () => shareTapped = true,
            ),
          ),
        );

        // Then
        expect(find.text('3 / 25 日オープン'), findsOneWidget);
        expect(find.text('1'), findsOneWidget);
        expect(find.text('TODAY'), findsOneWidget);

        // When: tapping door 4 and share button
        await tester.tap(find.text('4'));
        await tester.tap(find.text('シェア'));
        await tester.pump();

        // Then
        expect(tappedItem?.day, 4);
        expect(shareTapped, isTrue);
      },
    );
  });

  group('PwaInstallDialog', () {
    testWidgets(
      'shows install button and triggers onInstall and onClose when nativePrompt',
      (tester) async {
        // Given
        var installed = false;
        var closeCount = 0;

        await tester.pumpWidget(
          _wrapWithTheme(
            PwaInstallDialog(
              mode: PwaInstallGuideMode.nativePrompt,
              onInstall: () => installed = true,
              onClose: () => closeCount++,
            ),
          ),
        );

        // Then
        expect(find.text('ホーム画面に追加しませんか？'), findsOneWidget);
        expect(find.text('ホーム画面に追加'), findsOneWidget);
        expect(find.text('あとで'), findsOneWidget);
        expect(find.textContaining('引き継がれません'), findsNothing);

        // When
        await tester.tap(find.text('ホーム画面に追加'));
        await tester.tap(find.text('あとで'));
        await tester.tap(find.byIcon(Icons.close_rounded));
        await tester.pump();

        // Then
        expect(installed, isTrue);
        expect(closeCount, 2);
      },
    );

    testWidgets(
      'shows iOS steps, hides install button, and triggers onClose when iosSafariGuide',
      (tester) async {
        // Given
        var closeCount = 0;

        await tester.pumpWidget(
          _wrapWithTheme(
            PwaInstallDialog(
              mode: PwaInstallGuideMode.iosSafariGuide,
              onClose: () => closeCount++,
            ),
          ),
        );

        // Then
        expect(find.text('ホーム画面に追加しませんか？'), findsOneWidget);
        expect(find.text('1. 画面下部の共有アイコンをタップ'), findsOneWidget);
        expect(find.text('2. 「ホーム画面に追加」を選択'), findsOneWidget);
        expect(find.textContaining('引き継がれません'), findsOneWidget);
        expect(find.text('ホーム画面に追加'), findsNothing);
        expect(find.text('あとで'), findsNothing);

        // When
        await tester.tap(find.text('閉じる'));
        await tester.tap(find.byIcon(Icons.close_rounded));
        await tester.pump();

        // Then
        expect(closeCount, 2);
      },
    );
  });

  group('DayInspectorCard', () {
    testWidgets('submits article URL and memo when todayUnopened', (
      tester,
    ) async {
      // Given
      String? savedUrl;
      String? savedTitle;
      String? savedMemo;
      const item = AdventDoorItem(
        day: 5,
        dateKey: '2026-12-05',
        status: AdventDoorStatus.todayUnopened,
      );

      await tester.pumpWidget(
        _wrapWithTheme(
          DayInspectorCard(
            item: item,
            onSave: (url, {title, memo}) {
              savedUrl = url;
              savedTitle = title;
              savedMemo = memo;
            },
          ),
        ),
      );

      // When
      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), 'https://zenn.dev/example/5');
      await tester.enterText(fields.at(1), 'Subgrid 実践');
      await tester.enterText(fields.at(2), 'わかりやすかった');
      await tester.tap(find.text('この日の記事を登録する'));
      await tester.pump();

      // Then
      expect(find.text('DAY 05'), findsOneWidget);
      expect(savedUrl, 'https://zenn.dev/example/5');
      expect(savedTitle, 'Subgrid 実践');
      expect(savedMemo, 'わかりやすかった');
    });
  });
}
