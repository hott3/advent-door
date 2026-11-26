import 'package:advent_door/main.dart';
import 'package:advent_door/models/advent_entry.dart';
import 'package:advent_door/repositories/advent_repository.dart';
import 'package:advent_door/services/advent_clock.dart';
import 'package:advent_door/services/advent_storage.dart';
import 'package:advent_door/view_models/advent_calendar_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

class _StubAdventStorage implements AdventStorage {
  @override
  Future<AdventStorageData> load() async => const AdventStorageData();

  @override
  Future<void> save(AdventStorageData data) async {}

  @override
  Future<void> clear() async {}
}

void main() {
  testWidgets('AdventDoorApp renders AdventCalendarPage', (tester) async {
    // Given
    final viewModel = AdventCalendarViewModel(
      repository: AdventRepository(
        clock: AdventClock(nowProvider: () => DateTime(2026, 12, 1)),
        storage: _StubAdventStorage(),
      ),
    );
    await viewModel.load();

    // When
    await tester.pumpWidget(AdventDoorApp(viewModel: viewModel));
    await tester.pumpAndSettle();

    // Then
    expect(find.text('Advent Door'), findsOneWidget);
    expect(find.text('0 / 25 日オープン'), findsOneWidget);
  });
}
