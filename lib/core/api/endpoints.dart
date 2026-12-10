class Endpoints {
  static const String prayerTimings = 'timings';
  static const String azkarItems = 'azkar/items';

  static const String hadithItems = 'editions/ara-nawawi.json';

  static const String quranSurahs = 'surah';
  //radio
  static const String recitersTab = 'reciters';
  static const String radiosTab = 'radios';

  static String quranSurahDetails(int surahNumber) {
    return 'surah/$surahNumber';
  }

  static String quranSurahAudio(int surahNumber) {
    return 'surah/$surahNumber/ar.alafasy';
  }
}
