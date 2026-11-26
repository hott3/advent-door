import 'package:advent_door/main.dart';
import 'package:advent_door/models/advent_entry.dart';
import 'package:advent_door/repositories/advent_repository.dart';
import 'package:advent_door/services/advent_clock.dart';
import 'package:advent_door/services/advent_storage.dart';
import 'package:advent_door/view_models/advent_calendar_view_model.dart';
import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _InMemoryAdventStorage implements AdventStorage {
  _InMemoryAdventStorage([AdventStorageData? initial])
      : data = initial ?? const AdventStorageData();

  AdventStorageData data;

  @override
  Future<AdventStorageData> load() async => data;

  @override
  Future<void> save(AdventStorageData newData) async {
    data = newData;
  }

  @override
  Future<void> clear() async {
    data = const AdventStorageData();
  }
}

Future<AdventCalendarViewModel> _createLoadedViewModel({
  required DateTime now,
  AdventStorageData? initialData,
}) async {
  final repository = AdventRepository(
    clock: AdventClock(nowProvider: () => now),
    storage: _InMemoryAdventStorage(initialData),
  );
  final viewModel = AdventCalendarViewModel(repository: repository);
  await viewModel.load();
  return viewModel;
}

void main() {
  group('AdventCalendarPage integration', () {
    testWidgets(
      'renders all 25 doors and initial 0 / 25 progress count',
      (tester) async {
        // Given
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final viewModel = await _createLoadedViewModel(
          now: DateTime(2026, 12, 5),
        );

        // When
        await tester.pumpWidget(AdventDoorApp(viewModel: viewModel));
        await tester.pumpAndSettle();

        // Then
        expect(find.byType(AdventDoorCell), findsNWidgets(25));
        expect(find.text('0 / 25 日オープン'), findsOneWidget);
      },
    );

    testWidgets(
      'auto-saves immediately on paste/input for today unopened door and updates progress to 1 / 25',
      (tester) async {
        // Given
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final viewModel = await _createLoadedViewModel(
          now: DateTime(2026, 12, 5),
        );
        await tester.pumpWidget(AdventDoorApp(viewModel: viewModel));
        await tester.pumpAndSettle();

        // When
        await tester.tap(find.text('5'));
        await tester.pumpAndSettle();

        expect(find.byType(EntryDialog), findsOneWidget);
        await tester.enterText(
          find.byType(TextField),
          'https://example.com/day5',
        );
        await tester.pumpAndSettle();

        // Then
        expect(find.byType(EntryDialog), findsNothing);
        expect(find.text('1 / 25 日オープン'), findsOneWidget);
        expect(viewModel.completedCount, 1);
        expect(viewModel.days[4].entry?.url, 'https://example.com/day5');
      },
    );

    testWidgets(
      'shows read-only notice when tapping a past empty door',
      (tester) async {
        // Given
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final viewModel = await _createLoadedViewModel(
          now: DateTime(2026, 12, 5),
        );
        await tester.pumpWidget(AdventDoorApp(viewModel: viewModel));
        await tester.pumpAndSettle();

        // When
        await tester.tap(find.text('2'));
        await tester.pumpAndSettle();

        // Then
        expect(find.byType(EntryDialog), findsOneWidget);
        expect(find.text('12月2日は未開放のまま過ぎました'), findsOneWidget);
        expect(
          find.text('その日だけの読書体験を大切にするため、後から埋め戻すことはできません。'),
          findsOneWidget,
        );
        expect(find.byType(TextField), findsNothing);
      },
    );

    testWidgets(
      'opens ShareSheet on share tap and shows SnackBar after copying Markdown',
      (tester) async {
        // Given
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        String? copiedText;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            final args = call.arguments as Map<dynamic, dynamic>;
            copiedText = args['text'] as String?;
          }
          return null;
        });
        addTearDown(() {
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
              .setMockMethodCallHandler(SystemChannels.platform, null);
        });

        final viewModel = await _createLoadedViewModel(
          now: DateTime(2026, 12, 5),
          initialData: const AdventStorageData(
            entries: <String, AdventEntry>{
              '2026-12-05': AdventEntry(
                dateKey: '2026-12-05',
                url: 'https://example.com/day5',
                title: 'Day 5 Article',
              ),
            },
          ),
        );
        await tester.pumpWidget(AdventDoorApp(viewModel: viewModel));
        await tester.pumpAndSettle();

        // When
        await tester.tap(find.text('シェア'));
        await tester.pumpAndSettle();

        expect(find.byType(ShareSheet), findsOneWidget);

        await tester.tap(find.text('Markdownをクリップボードにコピー'));
        await tester.pumpAndSettle();

        // Then
        expect(find.byType(ShareSheet), findsNothing);
        expect(find.text('Markdownをクリップボードにコピーしました'), findsOneWidget);
        expect(copiedText, contains('# 2026年 アドベントカレンダー読書ログ'));
        expect(copiedText, contains('https://example.com/day5'));
      },
    );

    testWidgets(
      'launches X share intent URI when tapping share to X in ShareSheet',
      (tester) async {
        // Given
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        Uri? launchedUri;
        final viewModel = await _createLoadedViewModel(
          now: DateTime(2026, 12, 5),
          initialData: const AdventStorageData(
            entries: <String, AdventEntry>{
              '2026-12-05': AdventEntry(
                dateKey: '2026-12-05',
                url: 'https://example.com/day5',
              ),
            },
          ),
        );
        await tester.pumpWidget(
          AdventDoorApp(
            viewModel: viewModel,
            onLaunchUri: (uri) async {
              launchedUri = uri;
              return true;
            },
          ),
        );
        await tester.pumpAndSettle();

        // When
        await tester.tap(find.text('シェア'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('今日の記録をXに投稿'));
        await tester.pumpAndSettle();

        // Then
        expect(launchedUri, isNotNull);
        expect(launchedUri?.host, 'twitter.com');
        expect(launchedUri?.path, '/intent/tweet');
        expect(launchedUri?.queryParameters['text'], contains('#AdventDoor'));
      },
    );
  });
}
