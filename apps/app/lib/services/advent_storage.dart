import 'dart:convert';

import 'package:advent_door/models/advent_entry.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persistence interface for Advent calendar entries.
abstract interface class AdventStorage {
  Future<AdventStorageData> load();

  Future<void> save(AdventStorageData data);

  Future<void> clear();
}

/// [SharedPreferences]-backed implementation of [AdventStorage].
class SharedPreferencesAdventStorage implements AdventStorage {
  const SharedPreferencesAdventStorage({
    Future<SharedPreferences> Function()? preferencesProvider,
  }) : _preferencesProvider =
            preferencesProvider ?? SharedPreferences.getInstance;

  static const String storageKey = 'advent_door_data_v1';

  final Future<SharedPreferences> Function() _preferencesProvider;

  @override
  Future<AdventStorageData> load() async {
    final prefs = await _preferencesProvider();
    final raw = prefs.getString(storageKey);
    if (raw == null || raw.isEmpty) {
      return const AdventStorageData();
    }

    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return AdventStorageData.fromJson(decoded);
      }
      return const AdventStorageData();
    } on FormatException {
      return const AdventStorageData();
    }
  }

  @override
  Future<void> save(AdventStorageData data) async {
    final prefs = await _preferencesProvider();
    final encoded = jsonEncode(data.toJson());
    await prefs.setString(storageKey, encoded);
  }

  @override
  Future<void> clear() async {
    final prefs = await _preferencesProvider();
    await prefs.remove(storageKey);
  }
}
