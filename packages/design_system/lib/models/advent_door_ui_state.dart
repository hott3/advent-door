// ignore: deprecated_member_use
import 'package:flutter/foundation.dart';

/// Visual state of a single advent calendar door.
enum AdventDoorStatus {
  /// Today's door that has not been registered yet.
  todayUnopened,

  /// Today's door that already has a registered article.
  todayRegistered,

  /// Past day's door that was never opened (read-only).
  pastEmpty,

  /// Past day's door that was opened and registered (editable).
  pastRegistered,

  /// Future day's door that cannot be opened yet (locked).
  futureLocked,
}

/// UI convenience getters for [AdventDoorStatus].
extension AdventDoorStatusX on AdventDoorStatus {
  bool get isEditable =>
      this == AdventDoorStatus.todayUnopened ||
      this == AdventDoorStatus.todayRegistered ||
      this == AdventDoorStatus.pastRegistered;

  bool get isOpened =>
      this == AdventDoorStatus.todayRegistered ||
      this == AdventDoorStatus.pastRegistered;

  bool get isToday =>
      this == AdventDoorStatus.todayUnopened ||
      this == AdventDoorStatus.todayRegistered;

  bool get isLocked =>
      this == AdventDoorStatus.futureLocked ||
      this == AdventDoorStatus.pastEmpty;
}

/// Pure UI display model representing a single day cell in the advent calendar.
@immutable
class AdventDoorItem {
  const AdventDoorItem({
    required this.day,
    required this.dateKey,
    required this.status,
    this.url,
    this.title,
    this.memo,
  });

  final int day;
  final String dateKey;
  final AdventDoorStatus status;
  final String? url;
  final String? title;
  final String? memo;

  bool get hasEntry => url != null && url!.trim().isNotEmpty;

  AdventDoorItem copyWith({
    int? day,
    String? dateKey,
    AdventDoorStatus? status,
    String? url,
    String? title,
    String? memo,
  }) {
    return AdventDoorItem(
      day: day ?? this.day,
      dateKey: dateKey ?? this.dateKey,
      status: status ?? this.status,
      url: url ?? this.url,
      title: title ?? this.title,
      memo: memo ?? this.memo,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is AdventDoorItem &&
        other.day == day &&
        other.dateKey == dateKey &&
        other.status == status &&
        other.url == url &&
        other.title == title &&
        other.memo == memo;
  }

  @override
  int get hashCode => Object.hash(day, dateKey, status, url, title, memo);
}
