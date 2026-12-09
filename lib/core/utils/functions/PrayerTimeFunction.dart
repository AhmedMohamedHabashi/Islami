import 'package:islami/features/time/domain/entities/azan_schedule_entity.dart';

class PrayerTimeFunction {
  static const List<String> prayerKeys = [
    'Fajr',
    'Dhuhr',
    'Asr',
    'Maghrib',
    'Isha',
  ];

  static const List<({String key, int id})> prayerConfigs = [
    (key: 'Fajr', id: 101),
    (key: 'Dhuhr', id: 102),
    (key: 'Asr', id: 103),
    (key: 'Maghrib', id: 104),
    (key: 'Isha', id: 105),
  ];

  static String? mapPrayerKey(String name) {
    final lower = name.trim().toLowerCase();
    if (name.contains('الفجر') || lower.contains('fajr')) return 'Fajr';
    if (name.contains('الظهر') || lower.contains('dhuhr')) return 'Dhuhr';
    if (name.contains('العصر') || lower.contains('asr')) return 'Asr';
    if (name.contains('المغرب') || lower.contains('maghrib')) return 'Maghrib';
    if (name.contains('العشاء') || lower.contains('isha')) return 'Isha';
    return null;
  }

  static String formatTodayDate([DateTime? now]) {
    final current = now ?? DateTime.now();
    final day = current.day.toString().padLeft(2, '0');
    final month = current.month.toString().padLeft(2, '0');
    final year = current.year.toString();
    return '$day-$month-$year';
  }

  static String convertTo12HourFormat(String time24) {
    try {
      final cleanTime = time24.split(' ').first;
      final parts = cleanTime.split(':');
      int hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      final period = hour >= 12 ? 'PM' : 'AM';

      if (hour == 0) {
        hour = 12;
      } else if (hour > 12) {
        hour -= 12;
      }

      final formattedMinute = minute.toString().padLeft(2, '0');
      return '${hour.toString().padLeft(2, '0')}:$formattedMinute $period';
    } catch (_) {
      return time24;
    }
  }

  static ({int hour, int minute})? _parseHourMinute(String rawTime) {
    try {
      final trimmed = rawTime.trim();
      final cleanTime = trimmed.split(' ').first;
      final parts = cleanTime.split(':');
      if (parts.length < 2) return null;

      final parsedHour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      final upper = trimmed.toUpperCase();
      final hasPm = upper.contains('PM') || trimmed.contains('م');
      final hasAm = upper.contains('AM') || trimmed.contains('ص');

      int hour = parsedHour;
      if (hasPm) {
        hour = parsedHour < 12 ? parsedHour + 12 : 12;
      } else if (hasAm) {
        hour = parsedHour == 12 ? 0 : parsedHour;
      }

      return (hour: hour, minute: minute);
    } catch (_) {
      return null;
    }
  }

  static String calculateNextPrayerKey(Map<String, String> timings) {
    final now = DateTime.now();
    for (final key in prayerKeys) {
      final rawTime = timings[key];
      if (rawTime == null) continue;
      final hm = _parseHourMinute(rawTime);
      if (hm == null) continue;

      final prayerTime = DateTime(
        now.year,
        now.month,
        now.day,
        hm.hour,
        hm.minute,
      );
      if (prayerTime.isAfter(now)) {
        return key;
      }
    }
    return 'Fajr';
  }

  static DateTime? parsePrayerDateTime({
    required String time24,
    required DateTime referenceDate,
    DateTime? now,
  }) {
    final currentTime = now ?? DateTime.now();
    final hm = _parseHourMinute(time24);
    if (hm == null) return null;

    var prayerDateTime = DateTime(
      referenceDate.year,
      referenceDate.month,
      referenceDate.day,
      hm.hour,
      hm.minute,
    );

    if (!prayerDateTime.isAfter(currentTime)) {
      prayerDateTime = prayerDateTime.add(const Duration(days: 1));
    }

    return prayerDateTime;
  }

  static Map<String, DateTime> buildPrayerDateTimes({
    required Map<String, String> timings,
    required DateTime referenceDate,
    DateTime? now,
  }) {
    final result = <String, DateTime>{};
    for (final key in prayerKeys) {
      final rawTime = timings[key];
      if (rawTime == null || rawTime.trim().isEmpty) continue;

      final parsed = parsePrayerDateTime(
        time24: rawTime,
        referenceDate: referenceDate,
        now: now,
      );
      if (parsed != null) {
        result[key] = parsed;
      }
    }
    return result;
  }

  static List<AzanScheduleEntity> buildAzanSchedules({
    required Map<String, String> timings,
    required DateTime referenceDate,
    DateTime? now,
  }) {
    final dateTimesMap = buildPrayerDateTimes(
      timings: timings,
      referenceDate: referenceDate,
      now: now,
    );

    final schedules = <AzanScheduleEntity>[];
    for (final item in prayerConfigs) {
      final scheduledTime = dateTimesMap[item.key];
      if (scheduledTime == null) continue;

      schedules.add(
        AzanScheduleEntity(
          id: item.id,
          prayerName: item.key,
          scheduledTime: scheduledTime,
          isFajr: item.key.toLowerCase() == 'fajr',
        ),
      );
    }

    schedules.sort((a, b) => a.scheduledTime.compareTo(b.scheduledTime));
    return schedules;
  }
}
