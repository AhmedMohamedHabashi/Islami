import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'locale_state.dart';

class LocaleCubit extends Cubit<LocaleState> {
  static const String _languageKey = 'selected_language';

  LocaleCubit() : super(const LocaleState(locale: Locale('ar'))) {
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLanguage = prefs.getString(_languageKey);

      if (savedLanguage == 'ar' || savedLanguage == 'en') {
        emit(LocaleState(locale: Locale(savedLanguage!)));
      }
    } catch (e) {
      debugPrint('Failed to load saved language: $e');
    }
  }

  Future<void> setLanguage(String languageCode) async {
    if (languageCode != 'ar' && languageCode != 'en') return;

    if (state.locale.languageCode == languageCode) return;

    emit(LocaleState(locale: Locale(languageCode)));

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, languageCode);
    } catch (e) {
      debugPrint('Failed to save selected language: $e');
    }
  }

  Future<void> changeLanguage() async {
    final newLanguage = state.locale.languageCode == 'ar' ? 'en' : 'ar';

    await setLanguage(newLanguage);
  }
}
