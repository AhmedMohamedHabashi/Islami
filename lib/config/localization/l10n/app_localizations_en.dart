// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Islami';

  @override
  String get welcome => 'Illuminate Your Heart with Faith';

  @override
  String get language => 'Language';

  @override
  String get arabic => 'Arabic';

  @override
  String get english => 'English';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get finish => 'Finish';

  @override
  String get welcomeTitle => 'Welcome to Islami';

  @override
  String get welcomeDescription =>
      'Your companion for the Quran, Azkar, and daily worship.';

  @override
  String get readingTitle => 'Reading the Quran';

  @override
  String get readingDescription => 'Read, and your Lord is the Most Generous.';

  @override
  String get azkarTitle => 'Azkar';

  @override
  String get azkarDescription =>
      'Glorify the Name of your Lord, the Most High.';

  @override
  String get radioTitle => 'Holy Quran Radio';

  @override
  String get radioDescription =>
      'Listen to the Holy Quran Radio anytime with ease.';

  @override
  String get ayahRangeTitle => 'Select Memorization Range (Optional)';

  @override
  String get fromAyah => 'From Ayah';

  @override
  String get toAyah => 'To Ayah';

  @override
  String get recitationModeTitle => 'Preferred Recitation Mode';

  @override
  String get repetitionMode => 'Read & Repeat';

  @override
  String get errorMode => 'Smart Recitation';

  @override
  String selectedSurah(String surahName) {
    return 'You selected $surahName';
  }

  @override
  String ayahCount(String count) {
    return '$count Ayahs';
  }

  @override
  String get notStartedYet => 'Not started yet';

  @override
  String get meccan => 'Meccan';

  @override
  String get medinan => 'Medinan';

  @override
  String get dailyWirdRecitation => 'Daily Recitation';

  @override
  String consecutiveDays(String count) {
    return '$count consecutive days';
  }

  @override
  String surahAlKahfVerses(String start, String end) {
    return 'Surah Al-Kahf • Verses $start - $end';
  }

  @override
  String get currentProgress => 'Current Progress';

  @override
  String get continueMemorizationNow => 'Continue Memorization Now';

  @override
  String get noMatchingSurahs => 'No matching Surahs found';

  @override
  String get quranSurahsTitle => 'Quran Surahs';

  @override
  String surahCount(int count) {
    return '$count Surahs';
  }

  @override
  String get radio => 'Radio';

  @override
  String get reciters => 'Reciters';

  @override
  String get time => 'Prayer Times';

  @override
  String get tasbih => 'Tasbih';

  @override
  String get hadith => 'Hadith';

  @override
  String get quran => 'Quran';

  @override
  String get recitationReportHelpTitle => 'Report Guide';

  @override
  String get recitationReportHelpMessage =>
      'The report displays your recitation accuracy, correct, incorrect, and missing words, along with an analysis of flagged words and recommendations to help you review your recitation.';

  @override
  String get recitationReportTitle => 'Recitation Review Report';

  @override
  String recitationPronunciationAlert(Object word) {
    return 'Pronunciation alert for: ($word)';
  }

  @override
  String recitationAyahNumber(Object number) {
    return 'Ayah $number';
  }

  @override
  String recitationCorrectFace(Object ruleName) {
    return 'Correct pronunciation ($ruleName)';
  }

  @override
  String get recitationRecordedTitle => 'Your recorded recitation';

  @override
  String get recitationGuidanceTitle => 'AI Guidance for Your Next Review';

  @override
  String get recitationApproveButton => 'Approve Result';

  @override
  String get recitationRetryButton => 'Retry Recitation';

  @override
  String get startRecitation => 'Start Recitation';

  @override
  String get prayTimeHeader => 'Prayer Times';

  @override
  String get fajr => 'Fajr';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get asr => 'Asr';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Isha';

  @override
  String get nextPray => 'Next Pray';

  @override
  String get azkarSectionHeader => 'Azkar';

  @override
  String get morningAzkar => 'Morning Azkar';

  @override
  String get eveningAzkar => 'Evening Azkar';

  @override
  String get wakingUpAzkar => 'Waking Up Azkar';

  @override
  String get adhanAzkar => 'Adhan Azkar';

  @override
  String get afterPrayerAzkar => 'After Prayer Azkar';

  @override
  String get sleepingAzkar => 'Sleeping Azkar';

  @override
  String get beforeWuduAzkar => 'Before Wudu Azkar';

  @override
  String get afterWuduAzkar => 'After Wudu Azkar';

  @override
  String get leavingHomeAzkar => 'Leaving Home Azkar';

  @override
  String get enteringHomeAzkar => 'Entering Home Azkar';

  @override
  String get rainAzkar => 'After Rain Azkar';

  @override
  String get witrPrayerAzkar => 'After Witr Prayer Azkar';

  @override
  String get returningFromTravelAzkar => 'Returning from Travel Azkar';

  @override
  String get masharHaramAzkar => 'Mashar Al-Haram Azkar';

  @override
  String get recitationHelpTitle => 'Voice Recitation Guide';

  @override
  String get recitationHelpMessage =>
      '1. Choose the Surah and the range of Ayahs you want to recite.\n\n2. Read the displayed Ayahs and review them carefully.\n\n3. Tap the microphone button to start recitation.\n\n4. Try to recite clearly and carefully.\n\n5. Tap Finish Recitation to view your review report and see correct, incorrect, and missing words.';

  @override
  String get dialogOkButton => 'OK';

  @override
  String get searchSurahHint => 'Search by Surah name or Juz...';

  @override
  String get recitationMode => 'Recitation mode';

  @override
  String get recording => 'Recording';

  @override
  String get listenToAyah => 'Listen to the ayah';

  @override
  String get finishRecitation => 'Finish recitation';

  @override
  String get showMore => 'Show more';

  @override
  String get showLess => 'Show less';

  @override
  String get networkError => 'No Internet Connection';

  @override
  String get timeoutError => 'Request timed out';

  @override
  String get serverError => 'Server Error';

  @override
  String get unexpectedError => 'An unexpected error occurred';

  @override
  String get badRequest => 'Invalid request';

  @override
  String get unauthorized => 'Unauthorized access';

  @override
  String get forbidden => 'Access denied';

  @override
  String get notFound => 'Requested resource not found';

  @override
  String get conflict => 'Request conflict';

  @override
  String get validationError => 'Invalid data';

  @override
  String get tooManyRequests => 'Too many requests, please try again later';

  @override
  String get serviceUnavailable => 'Service temporarily unavailable';

  @override
  String get cacheError => 'Cache Error';

  @override
  String get requestCancelled => 'Request was cancelled';

  @override
  String get retry => 'Retry';

  @override
  String get selectSurahFirst => 'Please select a Surah first';

  @override
  String get noAyahsFound => 'No Ayahs found in the selected range.';

  @override
  String get listeningStatus => 'Listening...';

  @override
  String get readyToRecite => 'Ready to recite. Tap the microphone to start.';

  @override
  String get speechUnavailable =>
      'Speech recognition service is currently unavailable';

  @override
  String get speechRecognitionError =>
      'An error occurred during speech recognition. Please try again';

  @override
  String get somethingWentWrongTitle => 'Something went wrong';

  @override
  String get saved => 'Saved';

  @override
  String get suggested => 'Suggested';

  @override
  String get microphonePermissionDenied =>
      'Microphone permission is required to start recording.';

  @override
  String get audioRecordingError => 'An error occurred while recording audio.';

  @override
  String get homeSearchHint => 'Surah Name';

  @override
  String get mostRecently => 'Most Recently';

  @override
  String get surahsList => 'Surahs List';

  @override
  String get noDailyWird => 'You haven\'t set your daily wird yet';

  @override
  String get setDailyWird => 'Set Daily Wird';

  @override
  String get completedToday => 'Daily wird completed today';

  @override
  String get notCompletedToday => 'You haven\'t completed today\'s wird yet';

  @override
  String get dailyWirdCompleted => 'Completed';

  @override
  String get dailyWirdRemaining => 'Not completed';

  @override
  String surahVerses(String surahName, String start, String end) {
    return 'Surah $surahName • Verses $start - $end';
  }

  @override
  String get dailyWirdCompleteTitle => 'Complete Daily Wird';

  @override
  String get dailyWirdCompleteMessage =>
      'Have you finished reading and repeating the selected verses?';

  @override
  String get confirmCompletion => 'Confirm Completion';

  @override
  String get dailyWirdCompletionError =>
      'Could not save your Wird completion. Please try again.';

  @override
  String get aiDailyWirdSupportedRange =>
      'Smart recitation currently supports only Surah Al-Fatiha, verses 1 to 7.';

  @override
  String get analyzingRecitation => 'Analyzing your recitation...';

  @override
  String get recitationAnalysisError =>
      'Unable to analyze the recitation. Please try again.';

  @override
  String get recitationMissingWord => 'Missing word';

  @override
  String get recitationPronunciationDifference => 'Pronunciation difference';

  @override
  String recitationExpectedWordHint(String word) {
    return 'Expected word: $word';
  }

  @override
  String recitationExpectedAndRecordedHint(String expected, String recorded) {
    return 'Expected: $expected - Recorded: $recorded';
  }

  @override
  String get recitationTajweedGuidanceTitle => 'Tajweed Guidance';

  @override
  String get recitationTajweedGuidanceDescription =>
      'Review the tajweed rules to improve your pronunciation.';

  @override
  String get recitationRepetitionGuidanceTitle => 'Repetition Schedule';

  @override
  String get recitationRepetitionGuidanceDescription =>
      'Repeat the verses regularly to improve your memorization.';

  @override
  String get recitationPerformanceLabel => 'Performance Rating';

  @override
  String get recitationExcellent => 'Excellent';

  @override
  String get recitationVeryGood => 'Very Good';

  @override
  String get recitationGood => 'Good';

  @override
  String get recitationNeedsReview => 'Needs Review';

  @override
  String get recitationCorrectWords => 'Correct Words';

  @override
  String get recitationIncorrectWords => 'Incorrect Words';

  @override
  String get recitationMissingWords => 'Missing Words';

  @override
  String get recitationCorrectPerformance => 'Correct Performance';

  @override
  String get recitationNeedsReviewDescription => 'Needs Review';

  @override
  String get recitationNeedsCompletion => 'Needs Completion';

  @override
  String get recitationAlertBadge => 'Alert';

  @override
  String get recitationApprovalFailed => 'Unable to approve the result';

  @override
  String get recitationApprovalFailedMessage =>
      'Make sure the report matches the selected daily portion.';

  @override
  String get recitationWordByWordAnalysis => 'Word-by-word Recitation Analysis';

  @override
  String get recitationTapWordToListen => 'Tap a word to listen';

  @override
  String get recitationCorrectPronunciation => 'Correct Pronunciation';

  @override
  String get recitationTajweedOrHesitationWarning =>
      'Tajweed / Hesitation Warning';

  @override
  String get recitationSkippedPosition => 'Skipped Position';

  @override
  String get emptyRecording => 'No audio was recorded. Please try again.';

  @override
  String get liveRecitationTitle => 'Live Audio Recitation';

  @override
  String ayahRange(int start, int end) {
    return 'From ayah $start to ayah $end';
  }

  @override
  String get recitationAccuracyLabel => 'Accuracy';

  @override
  String get radioSearchHint => 'Search for a radio or reciter...';

  @override
  String get noSearchResultsTitle => 'No Results Found';

  @override
  String get noSearchResultsMessage =>
      'We couldn\'t find any results matching your search. Try another name.';
}
