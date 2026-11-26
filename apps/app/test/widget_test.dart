import 'package:advent_door/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AdventDoorApp renders placeholder', (tester) async {
    await tester.pumpWidget(const AdventDoorApp());

    expect(find.text('Advent Door'), findsOneWidget);
  });
}
