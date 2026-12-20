import 'dart:async';

import 'package:advent_door/main.dart';
import 'package:advent_door/models/advent_entry.dart';
import 'package:advent_door/repositories/advent_repository.dart';
import 'package:advent_door/services/advent_clock.dart';
import 'package:advent_door/services/advent_storage.dart';
import 'package:advent_door/services/pwa_install_service.dart';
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

class _FakePwaInstallService implements PwaInstallService {
  _FakePwaInstallService({
    this.mode = PwaInstallMode.unsupported,
  });

  @override
  final PwaInstallMode mode;

  int promptCallCount = 0;
  final StreamController<PwaInstallMode> _controller =
      StreamController<PwaInstallMode>.broadcast();

  @override
  Stream<PwaInstallMode> get modeChanges => _controller.stream;

  @override
  Future<bool> promptInstall() async {
    promptCallCount++;
    return true;
  }

  @override
  void dispose() {
    unawaited(_controller.close());
  }
}

Future<AdventCalendarViewModel> _createLoadedViewModel({
  required DateTime now,
  AdventStorageData? initialData,
  PwaInstallService? pwaInstallService,
}) async {
  final repository = AdventRepository(
    clock: AdventClock(nowProvider: () => now),
    storage: _InMemoryAdventStorage(initialData),
  );
  final viewModel = AdventCalendarViewModel(
    repository: repository,
    pwaInstallService: pwaInstallService,
  );
  await viewModel.load();
  return viewModel;
}

void main() {
  group('AdventCalendarPage integration (Stitch 1:1 UI)', () {
    testWidgets(
      'renders all 25 ornament doors, DayInspectorCard, and initial 0 / 25 progress',
      (tester) async {
        // Given
        tester.view.physicalSize = const Size(1280, 1400);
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
        expect(find.byType(DayInspectorCard), findsOneWidget);
        expect(find.text('0 / 25'), findsOneWidget);
        expect(find.text('DAY 05'), findsOneWidget);
      },
    );

    testWidgets(
      'saves today entry via inline DayInspectorCard and updates progress to 1 / 25',
      (tester) async {
        // Given
        tester.view.physicalSize = const Size(1280, 1400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final viewModel = await _createLoadedViewModel(
          now: DateTime(2026, 12, 5),
        );
        await tester.pumpWidget(AdventDoorApp(viewModel: viewModel));
        await tester.pumpAndSettle();

        // When
        final fields = find.byType(TextField);
        await tester.enterText(fields.at(0), 'https://example.com/day5');
        await tester.tap(find.text('この日の記事を登録する'));
        await tester.pumpAndSettle();

        // Then
        expect(find.text('1 / 25'), findsOneWidget);
        expect(viewModel.completedCount, 1);
        expect(viewModel.days[4].entry?.url, 'https://example.com/day5');
        expect(find.text('内容を編集する'), findsOneWidget);
      },
    );

    testWidgets(
      'switches inline DayInspectorCard to read-only notice when tapping a past empty door',
      (tester) async {
        // Given
        tester.view.physicalSize = const Size(1280, 1400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final viewModel = await _createLoadedViewModel(
          now: DateTime(2026, 12, 5),
        );
        await tester.pumpWidget(AdventDoorApp(viewModel: viewModel));
        await tester.pumpAndSettle();

        // When: tap day 2 ornament cell (index 1)
        await tester.tap(find.byType(AdventDoorCell).at(1));
        await tester.pumpAndSettle();

        // Then
        expect(find.text('DAY 02'), findsOneWidget);
        expect(find.text('12月2日は未登録のまま過ぎました。'), findsOneWidget);
        expect(find.byType(TextField), findsNothing);
      },
    );

    testWidgets(
      'opens ShareSheet on share tap and shows SnackBar after copying Markdown',
      (tester) async {
        // Given
        tester.view.physicalSize = const Size(1280, 1400);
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
        await tester.tap(find.byTooltip('シェア'));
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
        tester.view.physicalSize = const Size(1280, 1400);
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
        await tester.tap(find.byTooltip('シェア'));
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

    testWidgets(
      'auto-shows PwaInstallDialog after first entry save and allows reopening via header button',
      (tester) async {
        // Given
        tester.view.physicalSize = const Size(1280, 1400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final pwaService = _FakePwaInstallService(
          mode: PwaInstallMode.nativePrompt,
        );
        final viewModel = await _createLoadedViewModel(
          now: DateTime(2026, 12, 5),
          pwaInstallService: pwaService,
        );
        await tester.pumpWidget(AdventDoorApp(viewModel: viewModel));
        await tester.pumpAndSettle();

        expect(find.byTooltip('ホーム画面に追加'), findsOneWidget);

        // When: first entry is saved via inline DayInspectorCard
        final fields = find.byType(TextField);
        await tester.enterText(fields.at(0), 'https://example.com/day5');
        await tester.tap(find.text('この日の記事を登録する'));
        await tester.pumpAndSettle();

        // Then: PwaInstallDialog opens automatically
        expect(find.byType(PwaInstallDialog), findsOneWidget);
        expect(viewModel.hasShownPwaPrompt, isTrue);

        // When: dismiss dialog and reopen via header button
        await tester.tap(find.text('あとで'));
        await tester.pumpAndSettle();
        expect(find.byType(PwaInstallDialog), findsNothing);

        await tester.tap(find.byTooltip('ホーム画面に追加'));
        await tester.pumpAndSettle();
        expect(find.byType(PwaInstallDialog), findsOneWidget);

        // When: tap install button inside dialog
        await tester.tap(find.text('ホーム画面に追加'));
        await tester.pumpAndSettle();

        // Then: promptInstall is invoked and dialog closes
        expect(pwaService.promptCallCount, 1);
        expect(find.byType(PwaInstallDialog), findsNothing);
      },
    );

    testWidgets(
      'hides header PWA button and skips auto-prompt when unsupported',
      (tester) async {
        // Given
        tester.view.physicalSize = const Size(1280, 1400);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final pwaService = _FakePwaInstallService(
          mode: PwaInstallMode.unsupported,
        );
        final viewModel = await _createLoadedViewModel(
          now: DateTime(2026, 12, 5),
          pwaInstallService: pwaService,
        );
        await tester.pumpWidget(AdventDoorApp(viewModel: viewModel));
        await tester.pumpAndSettle();

        expect(find.byTooltip('ホーム画面に追加'), findsNothing);

        // When: first entry is saved
        final fields = find.byType(TextField);
        await tester.enterText(fields.at(0), 'https://example.com/day5');
        await tester.tap(find.text('この日の記事を登録する'));
        await tester.pumpAndSettle();

        // Then: no PwaInstallDialog is shown
        expect(find.byType(PwaInstallDialog), findsNothing);
        expect(viewModel.hasShownPwaPrompt, isFalse);
      },
    );
  });
}
