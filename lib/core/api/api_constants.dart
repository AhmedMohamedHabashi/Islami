class ApiConstants {
  static const String prayerTimesBaseUrl = 'https://api.aladhan.com/v1/';
  static const String azkarBaseUrl = 'https://www.anaalmuslim.com/api/';

  static const String smartquranBaseUrl = 'https://api.alquran.cloud/v1/';

  static const String radioBaseUrl = 'https://www.mp3quran.net/api/v3/';

  static const String hadithBaseUrl =
      'https://cdn.jsdelivr.net/gh/fawazahmed0/hadith-api@1/';

  // AI Recitation Backend (Local Server)
  static const String recitationBaseUrl = 'http://192.168.43.218:8000/';
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration connectTimeout = Duration(seconds: 30);
}
