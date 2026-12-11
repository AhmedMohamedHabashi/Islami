import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:islami/core/constants/app_keys.dart';
import 'package:islami/features/daily_wird/data/models/daily_wird_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class DailyWirdLocalDataSource {
  Future<DailyWirdModel?> getDailyWird();

  Future<void> saveDailyWird(DailyWirdModel wird);

  Future<void> completeDailyWird({required DateTime date});
}

@LazySingleton(as: DailyWirdLocalDataSource)
class DailyWirdLocalDataSourceImpl implements DailyWirdLocalDataSource {
  @override
  Future<DailyWirdModel?> getDailyWird() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(AppKeys.dailyWird);

    if (stored == null) return null;

    try {
      final json = jsonDecode(stored) as Map<String, dynamic>;
      return DailyWirdModel.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveDailyWird(DailyWirdModel wird) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(AppKeys.dailyWird, jsonEncode(wird.toJson()));
  }

  @override
  Future<void> completeDailyWird({required DateTime date}) async {
    final wird = await getDailyWird();

    if (wird == null) return;

    final dateKey = _dateKey(date);

    if (wird.completedDates.contains(dateKey)) return;

    final updatedWird = DailyWirdModel(
      surahNumber: wird.surahNumber,
      surahName: wird.surahName,
      startAyah: wird.startAyah,
      endAyah: wird.endAyah,
      completedDates: [...wird.completedDates, dateKey],
    );

    await saveDailyWird(updatedWird);
  }

  String _dateKey(DateTime date) {
    final localDate = DateTime(date.year, date.month, date.day);

    return '${localDate.year.toString().padLeft(4, '0')}-'
        '${localDate.month.toString().padLeft(2, '0')}-'
        '${localDate.day.toString().padLeft(2, '0')}';
  }
}
