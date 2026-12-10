class DailyWirdEntity {
  final int surahNumber;
  final String surahName;
  final int startAyah;
  final int endAyah;
  final List<String> completedDates;

  const DailyWirdEntity({
    required this.surahNumber,
    required this.surahName,
    required this.startAyah,
    required this.endAyah,
    this.completedDates = const [],
  });

  int get totalAyahs => endAyah - startAyah + 1;

  bool get isValid => surahNumber > 0 && startAyah > 0 && endAyah >= startAyah;

  bool get isCompletedToday {
    final today = _dateOnly(DateTime.now());
    return _completedDateSet.contains(today);
  }

  int get currentStreak {
    final completed = _completedDateSet;
    final today = _dateOnly(DateTime.now());
    final yesterday = today.subtract(const Duration(days: 1));

    DateTime currentDate;

    if (completed.contains(today)) {
      currentDate = today;
    } else if (completed.contains(yesterday)) {
      currentDate = yesterday;
    } else {
      return 0;
    }

    var streak = 0;

    while (completed.contains(currentDate)) {
      streak++;
      currentDate = currentDate.subtract(const Duration(days: 1));
    }

    return streak;
  }

  Set<DateTime> get _completedDateSet {
    return completedDates
        .map(DateTime.tryParse)
        .whereType<DateTime>()
        .map(_dateOnly)
        .toSet();
  }

  static DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
}
