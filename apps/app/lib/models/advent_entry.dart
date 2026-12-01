import 'package:flutter/foundation.dart';

/// Represents a single day's reading entry in the Advent calendar.
@immutable
class AdventEntry {
  const AdventEntry({
    required this.dateKey,
    required this.url,
    this.title,
    this.memo,
  });

  factory AdventEntry.fromJson(Map<String, dynamic> json) {
    return AdventEntry(
      dateKey: json['dateKey'] as String,
      url: json['url'] as String,
      title: json['title'] as String?,
      memo: json['memo'] as String?,
    );
  }

  /// ISO 8601 date string (`YYYY-MM-DD`).
  final String dateKey;

  /// Pasted URL or text content (required).
  final String url;

  /// Optional article title.
  final String? title;

  /// Optional reading memo or impression.
  final String? memo;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'dateKey': dateKey,
      'url': url,
      if (title != null) 'title': title,
      if (memo != null) 'memo': memo,
    };
  }

  AdventEntry copyWith({
    String? dateKey,
    String? url,
    String? title,
    String? memo,
    bool clearTitle = false,
    bool clearMemo = false,
  }) {
    return AdventEntry(
      dateKey: dateKey ?? this.dateKey,
      url: url ?? this.url,
      title: clearTitle ? null : (title ?? this.title),
      memo: clearMemo ? null : (memo ?? this.memo),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is AdventEntry &&
        other.dateKey == dateKey &&
        other.url == url &&
        other.title == title &&
        other.memo == memo;
  }

  @override
  int get hashCode => Object.hash(dateKey, url, title, memo);
}

/// Persisted root data schema for Advent Door (`version: 1`).
@immutable
class AdventStorageData {
  const AdventStorageData({
    this.version = currentVersion,
    this.entries = const <String, AdventEntry>{},
    this.hasShownPwaPrompt = false,
  });

  factory AdventStorageData.fromJson(Map<String, dynamic> json) {
    final version = (json['version'] as int?) ?? currentVersion;
    final rawEntries =
        json['entries'] as Map<String, dynamic>? ?? const <String, dynamic>{};
    final parsedEntries = <String, AdventEntry>{};

    for (final entry in rawEntries.entries) {
      final value = entry.value;
      if (value is Map<String, dynamic>) {
        parsedEntries[entry.key] = AdventEntry.fromJson(value);
      }
    }

    return AdventStorageData(
      version: version,
      entries: Map<String, AdventEntry>.unmodifiable(parsedEntries),
      hasShownPwaPrompt: (json['hasShownPwaPrompt'] as bool?) ?? false,
    );
  }

  static const int currentVersion = 1;

  final int version;
  final Map<String, AdventEntry> entries;
  final bool hasShownPwaPrompt;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'version': version,
      'entries': entries.map(
        (key, value) => MapEntry<String, dynamic>(key, value.toJson()),
      ),
      'hasShownPwaPrompt': hasShownPwaPrompt,
    };
  }

  AdventStorageData copyWith({
    int? version,
    Map<String, AdventEntry>? entries,
    bool? hasShownPwaPrompt,
  }) {
    return AdventStorageData(
      version: version ?? this.version,
      entries: entries != null
          ? Map<String, AdventEntry>.unmodifiable(entries)
          : this.entries,
      hasShownPwaPrompt: hasShownPwaPrompt ?? this.hasShownPwaPrompt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is AdventStorageData &&
        other.version == version &&
        other.hasShownPwaPrompt == hasShownPwaPrompt &&
        mapEquals(other.entries, entries);
  }

  @override
  int get hashCode => Object.hash(
        version,
        hasShownPwaPrompt,
        Object.hashAll(entries.entries),
      );
}
