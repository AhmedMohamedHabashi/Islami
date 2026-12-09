import 'package:islami/core/constants/app_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeLocalDataSource {
  static const int _maxRecent = 5;

  Future<List<int>> getRecentSurahNumbers() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(AppKeys.recentSurahs) ?? const [];

    return stored.map(int.tryParse).whereType<int>().toList();
  }
  //...
  Future<void> saveRecentSurah(int number) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getRecentSurahNumbers();

    final updated = [
      number,
      ...current.where((n) => n != number),
    ].take(_maxRecent).toList();

    await prefs.setStringList(
      AppKeys.recentSurahs,
      updated.map((n) => n.toString()).toList(),
    );
  }
}