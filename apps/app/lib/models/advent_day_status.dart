/// Domain status of an Advent calendar door (December 1..25).
enum AdventDayStatus {
  /// Today's door, not yet registered.
  todayUnopened,

  /// Today's door, already registered.
  todayRegistered,

  /// Past day's door that was never registered (locked/read-only).
  pastEmpty,

  /// Past day's door that was already opened & registered (editable/deletable).
  pastRegistered,

  /// Future day's door (locked/read-only).
  futureLocked,
}

/// Domain rules for editing, deleting, and registration state.
extension AdventDayStatusRules on AdventDayStatus {
  /// Whether the user can create or update an entry for this door.
  bool get isEditable {
    return this == AdventDayStatus.todayUnopened ||
        this == AdventDayStatus.todayRegistered ||
        this == AdventDayStatus.pastRegistered;
  }

  /// Whether the user can delete an existing entry for this door.
  bool get isDeletable {
    return this == AdventDayStatus.todayRegistered ||
        this == AdventDayStatus.pastRegistered;
  }

  /// Whether an entry is registered for this door.
  bool get isRegistered {
    return this == AdventDayStatus.todayRegistered ||
        this == AdventDayStatus.pastRegistered;
  }
}

/// Resolves the [AdventDayStatus] for a given [day] (1..25) relative to
/// [effectiveTodayDay] (1..25) and whether an entry [isRegistered].
AdventDayStatus resolveAdventDayStatus({
  required int day,
  required int effectiveTodayDay,
  required bool isRegistered,
}) {
  if (day == effectiveTodayDay) {
    return isRegistered
        ? AdventDayStatus.todayRegistered
        : AdventDayStatus.todayUnopened;
  }
  if (day < effectiveTodayDay) {
    return isRegistered
        ? AdventDayStatus.pastRegistered
        : AdventDayStatus.pastEmpty;
  }
  return AdventDayStatus.futureLocked;
}

/// Formats an Advent calendar date key in ISO 8601 (`YYYY-MM-DD`) format.
String formatAdventDateKey({
  required int year,
  required int day,
}) {
  final paddedDay = day.toString().padLeft(2, '0');
  return '$year-12-$paddedDay';
}
