import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

void main() {
  runApp(const AdventDoorApp());
}

/// Root widget for the advent-door production app (Phase 1 skeleton).
class AdventDoorApp extends StatelessWidget {
  const AdventDoorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Advent Door',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB71C1C)),
        extensions: [AdventTheme.light()],
      ),
      home: const Scaffold(
        body: Center(
          child: AdventDoorPlaceholder(),
        ),
      ),
    );
  }
}
