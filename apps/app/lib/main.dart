import 'package:advent_door/pages/advent_calendar_page.dart';
import 'package:advent_door/repositories/advent_repository.dart';
import 'package:advent_door/services/advent_clock.dart';
import 'package:advent_door/services/advent_exporter.dart';
import 'package:advent_door/services/advent_storage.dart';
import 'package:advent_door/view_models/advent_calendar_view_model.dart';
import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  final repository = AdventRepository(
    clock: AdventClock(),
    storage: SharedPreferencesAdventStorage(
      preferencesProvider: () async => preferences,
    ),
    exporter: const AdventExporter(),
  );
  final viewModel = AdventCalendarViewModel(repository: repository);
  await viewModel.load();
  runApp(AdventDoorApp(viewModel: viewModel));
}

/// Root widget for the advent-door production app.
class AdventDoorApp extends StatelessWidget {
  const AdventDoorApp({
    super.key,
    required this.viewModel,
    this.onLaunchUri,
  });

  final AdventCalendarViewModel viewModel;
  final Future<bool> Function(Uri uri)? onLaunchUri;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'advent-door',
      theme: AdventTheme.themeData(),
      home: AdventCalendarPage(
        viewModel: viewModel,
        onLaunchUri: onLaunchUri,
      ),
    );
  }
}
