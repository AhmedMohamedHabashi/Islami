class Endpoints {
  static const String prayerTimings = 'timings';
  static const String azkarItems = 'azkar/items';

  // Hadith (الأربعون النووية)
  static const String hadithItems = 'editions/ara-nawawi.json';

  // Smart Quran
  static const String quranSurahs = 'surah';
  //radio
  static const String recitersTab = 'reciters';
  static const String radiosTab = 'radios';

  static String quranSurahDetails(int surahNumber) {
    return 'surah/$surahNumber';
  }
}