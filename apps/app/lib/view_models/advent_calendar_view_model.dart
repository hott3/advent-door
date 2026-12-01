import 'dart:async';

import 'package:advent_door/models/advent_day_status.dart';
import 'package:advent_door/models/advent_entry.dart';
import 'package:advent_door/repositories/advent_repository.dart';
import 'package:advent_door/services/pwa_install_service.dart';
import 'package:flutter/foundation.dart';

/// Immutable presentation state for a single Advent calendar day (1..25).
@immutable
class AdventDayCellState {
  const AdventDayCellState({
    required this.day,
    required this.dateKey,
    required this.status,
    this.entry,
  });

  final int day;
  final String dateKey;
  final AdventDayStatus status;
  final AdventEntry? entry;

  bool get isEditable => status.isEditable;
  bool get isDeletable => status.isDeletable;
}

/// ViewModel managing the 25-day Advent calendar state and user commands.
class AdventCalendarViewModel extends ChangeNotifier {
  AdventCalendarViewModel({
    required AdventRepository repository,
    PwaInstallService? pwaInstallService,
  })  : _repository = repository,
        _pwaInstallService = pwaInstallService ?? createPwaInstallService() {
    _pwaModeSubscription = _pwaInstallService.modeChanges.listen((_) {
      notifyListeners();
    });
  }

  static const int totalDays = 25;

  final AdventRepository _repository;
  final PwaInstallService _pwaInstallService;
  StreamSubscription<PwaInstallMode>? _pwaModeSubscription;

  AdventStorageData _data = const AdventStorageData();
  bool _isLoading = false;
  String? _errorMessage;
  bool _pendingAutoPwaPrompt = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  PwaInstallMode get pwaInstallMode => _pwaInstallService.mode;
  bool get canShowPwaInstall => pwaInstallMode != PwaInstallMode.unsupported;
  bool get hasShownPwaPrompt => _data.hasShownPwaPrompt;
  bool get pendingAutoPwaPrompt => _pendingAutoPwaPrompt;

  DateTime get effectiveDate => _repository.getEffectiveDate();
  DateTime? get debugDate => _repository.debugDate;

  Map<String, AdventEntry> get entries => _data.entries;

  /// Number of days (1..25) that currently have a registered entry.
  int get completedCount {
    final year = effectiveDate.year;
    var count = 0;
    for (var day = 1; day <= totalDays; day++) {
      final dateKey = formatAdventDateKey(year: year, day: day);
      if (_data.entries.containsKey(dateKey)) {
        count++;
      }
    }
    return count;
  }

  /// Computed state for all 25 Advent doors in chronological order (1..25).
  List<AdventDayCellState> get days {
    final today = effectiveDate;
    return List<AdventDayCellState>.generate(totalDays, (index) {
      final day = index + 1;
      final dateKey = formatAdventDateKey(year: today.year, day: day);
      final entry = _data.entries[dateKey];
      final status = _repository.getDayStatus(
        day: day,
        entries: _data.entries,
        effectiveDate: today,
      );
      return AdventDayCellState(
        day: day,
        dateKey: dateKey,
        status: status,
        entry: entry,
      );
    });
  }

  /// Loads persisted entries from storage.
  Future<void> load() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _data = await _repository.loadData();
    } catch (error) {
      _errorMessage = error.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Registers or updates an entry for [day].
  ///
  /// Returns `false` without modifying storage if [day] is not editable
  /// (`pastEmpty` or `futureLocked`) or if [url] is empty after trimming.
  Future<bool> saveEntry({
    required int day,
    required String url,
    String? title,
    String? memo,
  }) async {
    if (day < 1 || day > totalDays) {
      return false;
    }

    final trimmedUrl = url.trim();
    if (trimmedUrl.isEmpty) {
      return false;
    }

    final today = effectiveDate;
    final status = _repository.getDayStatus(
      day: day,
      entries: _data.entries,
      effectiveDate: today,
    );
    if (!status.isEditable) {
      return false;
    }

    final isFirstEntry = _data.entries.isEmpty;
    final dateKey = formatAdventDateKey(year: today.year, day: day);
    final normalizedTitle = _normalizeOptionalText(title);
    final normalizedMemo = _normalizeOptionalText(memo);

    final updatedEntry = AdventEntry(
      dateKey: dateKey,
      url: trimmedUrl,
      title: normalizedTitle,
      memo: normalizedMemo,
    );

    final updatedEntries = Map<String, AdventEntry>.from(_data.entries)
      ..[dateKey] = updatedEntry;
    final updatedData = _data.copyWith(entries: updatedEntries);

    await _repository.saveData(updatedData);
    _data = updatedData;
    if (isFirstEntry && !_data.hasShownPwaPrompt && canShowPwaInstall) {
      _pendingAutoPwaPrompt = true;
    }
    notifyListeners();
    return true;
  }

  /// Marks the automatic post-registration PWA prompt as consumed and
  /// persists `hasShownPwaPrompt: true`.
  Future<void> consumeAutoPwaPrompt() async {
    _pendingAutoPwaPrompt = false;
    if (!_data.hasShownPwaPrompt) {
      final updatedData = _data.copyWith(hasShownPwaPrompt: true);
      await _repository.saveData(updatedData);
      _data = updatedData;
    }
    notifyListeners();
  }

  /// Triggers the native browser PWA install prompt when supported.
  Future<bool> requestPwaInstall() async {
    if (pwaInstallMode != PwaInstallMode.nativePrompt) {
      return false;
    }
    return _pwaInstallService.promptInstall();
  }

  /// Deletes the entry for [day].
  ///
  /// Returns `false` without modifying storage if [day] is not deletable.
  Future<bool> deleteEntry(int day) async {
    if (day < 1 || day > totalDays) {
      return false;
    }

    final today = effectiveDate;
    final status = _repository.getDayStatus(
      day: day,
      entries: _data.entries,
      effectiveDate: today,
    );
    if (!status.isDeletable) {
      return false;
    }

    final dateKey = formatAdventDateKey(year: today.year, day: day);
    final updatedEntries = Map<String, AdventEntry>.from(_data.entries)
      ..remove(dateKey);
    final updatedData = _data.copyWith(entries: updatedEntries);

    await _repository.saveData(updatedData);
    _data = updatedData;
    notifyListeners();
    return true;
  }

  /// Exports all 25 days as a Markdown reading log.
  String exportMarkdown() {
    return _repository.exportMarkdown(
      _data.entries,
      year: effectiveDate.year,
    );
  }

  /// Builds an X (Twitter) Web Intent URI for [day], or `null` if no entry is
  /// registered for that day.
  Uri? buildShareTweetUri(int day) {
    if (day < 1 || day > totalDays) {
      return null;
    }
    final dateKey = formatAdventDateKey(year: effectiveDate.year, day: day);
    final entry = _data.entries[dateKey];
    if (entry == null) {
      return null;
    }
    return _repository.buildShareTweetUri(entry, day);
  }

  /// Overrides the current date in debug mode and notifies listeners.
  void setDebugDate(DateTime date) {
    _repository.setDebugDate(date);
    notifyListeners();
  }

  /// Clears any debug date override and notifies listeners.
  void clearDebugDate() {
    _repository.clearDebugDate();
    notifyListeners();
  }

  String? _normalizeOptionalText(String? value) {
    if (value == null) {
      return null;
    }
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  @override
  void dispose() {
    unawaited(_pwaModeSubscription?.cancel());
    _pwaInstallService.dispose();
    super.dispose();
  }
}
