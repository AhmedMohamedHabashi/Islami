// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'إسلامي';

  @override
  String get welcome => 'أَنِرْ قَلْبَكَ بِالإِيمَانِ';

  @override
  String get language => 'اللغة';

  @override
  String get arabic => 'العربية';

  @override
  String get english => 'الإنجليزية';

  @override
  String get back => 'السابق';

  @override
  String get next => 'التالي';

  @override
  String get finish => 'إنهاء';

  @override
  String get welcomeTitle => 'مرحبًا بك في تطبيق إسلامي';

  @override
  String get welcomeDescription => 'رفيقك في تلاوة القرآن والأذكار والعبادات.';

  @override
  String get readingTitle => 'قراءة القرآن الكريم';

  @override
  String get readingDescription => '﴿اقْرَأْ وَرَبُّكَ الْأَكْرَمُ﴾';

  @override
  String get azkarTitle => 'الأذكار';

  @override
  String get azkarDescription => '﴿سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى﴾';

  @override
  String get radioTitle => 'إذاعة القرآن الكريم';

  @override
  String get radioDescription =>
      'استمع إلى إذاعة القرآن الكريم مباشرةً عبر التطبيق';

  @override
  String get ayahRangeTitle => 'تحديد نطاق الحفظ (اختياري)';

  @override
  String get fromAyah => 'من الآية';

  @override
  String get toAyah => 'إلى الآية';

  @override
  String get recitationModeTitle => 'نمط التسميع المفضل';

  @override
  String get repetitionMode => 'القراءة والترديد';

  @override
  String get errorMode => 'التسميع الذكي';

  @override
  String selectedSurah(String surahName) {
    return 'اخترت $surahName';
  }

  @override
  String ayahCount(String count) {
    return '$count آية';
  }

  @override
  String get notStartedYet => 'لم تبدأ بعد';

  @override
  String get meccan => 'مكية';

  @override
  String get medinan => 'مدنية';

  @override
  String get dailyWirdRecitation => 'الورد اليومي - التسميع';

  @override
  String consecutiveDays(String count) {
    return '$count أيام متتالية';
  }

  @override
  String surahAlKahfVerses(String start, String end) {
    return 'سورة الكهف • الآيات $start - $end';
  }

  @override
  String get currentProgress => 'نسبة الإنجاز الحالية';

  @override
  String get continueMemorizationNow => 'متابعة الحفظ الآن';

  @override
  String get noMatchingSurahs => 'لا توجد سور مطابقة';

  @override
  String get quranSurahsTitle => 'سور القرآن الكريم';

  @override
  String surahCount(int count) {
    return '$count سور';
  }

  @override
  String get radio => 'الإذاعة';

  @override
  String get reciters => 'القراء';

  @override
  String get time => 'مواقيت الصلاة';

  @override
  String get tasbih => 'التسبيح';

  @override
  String get hadith => 'الحديث';

  @override
  String get quran => 'القرآن';

  @override
  String get recitationReportHelpTitle => 'دليل التقرير';

  @override
  String get recitationReportHelpMessage =>
      'يعرض التقرير نسبة الإتقان، والكلمات الصحيحة والخاطئة والناقصة، مع تحليل مواضع التنبيه وتوصيات تساعدك على مراجعة التلاوة.';

  @override
  String get recitationReportTitle => 'تقرير مراجعة التسميع';

  @override
  String recitationPronunciationAlert(Object word) {
    return 'تنبيه النطق في كلمة: ($word)';
  }

  @override
  String recitationAyahNumber(Object number) {
    return 'الآية $number';
  }

  @override
  String recitationCorrectFace(Object ruleName) {
    return 'الوجه الصحيح ($ruleName)';
  }

  @override
  String get recitationRecordedTitle => 'تسميعك المسجل';

  @override
  String get recitationGuidanceTitle =>
      'توجيهات الذكاء الاصطناعي للمراجعة القادمة';

  @override
  String get recitationApproveButton => 'اعتماد النتيجة';

  @override
  String get recitationRetryButton => 'إعادة التسميع';

  @override
  String get startRecitation => 'ابدأ التسميع';

  @override
  String get prayTimeHeader => 'مواقيت الصلاة';

  @override
  String get fajr => 'الفجر';

  @override
  String get dhuhr => 'الظهر';

  @override
  String get asr => 'العصر';

  @override
  String get maghrib => 'المغرب';

  @override
  String get isha => 'العشاء';

  @override
  String get nextPray => 'الصلاة القادمة';

  @override
  String get azkarSectionHeader => 'الأذكار';

  @override
  String get morningAzkar => 'أذكار الصباح';

  @override
  String get eveningAzkar => 'أذكار المساء';

  @override
  String get wakingUpAzkar => 'أذكار الاستيقاظ من النوم';

  @override
  String get adhanAzkar => 'أذكار الآذان';

  @override
  String get afterPrayerAzkar => 'الأذكار بعد السلام من الصلاة';

  @override
  String get sleepingAzkar => 'أذكار النوم';

  @override
  String get beforeWuduAzkar => 'الذكر قبل الوضوء';

  @override
  String get afterWuduAzkar => 'الذكر بعد الفراغ من الوضوء';

  @override
  String get leavingHomeAzkar => 'الذكر عند الخروج من المنزل';

  @override
  String get enteringHomeAzkar => 'الذكر عند دخول المنزل';

  @override
  String get rainAzkar => 'الذكر بعد نزول المطر';

  @override
  String get witrPrayerAzkar => 'الذكر عقب السلام من الوتر';

  @override
  String get returningFromTravelAzkar => 'ذكر الرجوع من السفر';

  @override
  String get masharHaramAzkar => 'الذكر عند المشعر الحرام';

  @override
  String get recitationHelpTitle => 'دليل التسميع الصوتي';

  @override
  String get recitationHelpMessage =>
      '1. اختر السورة ومجموعة الآيات التي تريد تسميعها.\n\n2. اقرأ الآيات الظاهرة أمامك وراجعها جيدًا.\n\n3. اضغط على زر الميكروفون لبدء التسميع.\n\n4. حاول قراءة الآيات بوضوح وتركيز.\n\n5. اضغط على إنهاء التسميع لعرض تقرير المراجعة ومعرفة الكلمات الصحيحة والأخطاء والكلمات الناقصة.';

  @override
  String get dialogOkButton => 'حسنًا';

  @override
  String get searchSurahHint => 'ابحث عن اسم السورة أو الجزء...';

  @override
  String get recitationMode => 'وضع التسميع';

  @override
  String get recording => 'جاري التسجيل';

  @override
  String get listenToAyah => 'استمع للآية';

  @override
  String get finishRecitation => 'إنهاء التسميع';

  @override
  String get showMore => 'عرض المزيد';

  @override
  String get showLess => 'عرض أقل';

  @override
  String get networkError => 'لا يوجد اتصال بالإنترنت';

  @override
  String get timeoutError => 'انتهت مهلة الاتصال';

  @override
  String get serverError => 'حدث خطأ في الخادم';

  @override
  String get unexpectedError => 'حدث خطأ غير متوقع';

  @override
  String get badRequest => 'طلب غير صالح';

  @override
  String get unauthorized => 'غير مصرح بالوصول';

  @override
  String get forbidden => 'تم رفض الوصول';

  @override
  String get notFound => 'العنصر المطلوب غير موجود';

  @override
  String get conflict => 'يوجد تعارض في الطلب';

  @override
  String get validationError => 'البيانات المدخلة غير صحيحة';

  @override
  String get tooManyRequests => 'طلبات كثيرة جدًا، حاول مرة أخرى لاحقًا';

  @override
  String get serviceUnavailable => 'الخدمة غير متاحة مؤقتًا';

  @override
  String get cacheError => 'حدث خطأ في التخزين المحلي';

  @override
  String get requestCancelled => 'تم إلغاء الطلب';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get selectSurahFirst => 'من فضلك اختر السورة أولاً';

  @override
  String get noAyahsFound => 'لم يتم العثور على آيات في النطاق المحدد.';

  @override
  String get listeningStatus => 'جاري الاستماع...';

  @override
  String get readyToRecite => 'استعد للتسميع عند الضغط على الميكروفون';

  @override
  String get speechUnavailable => 'خدمة التعرف على الكلام غير متاحة حاليًا';

  @override
  String get speechRecognitionError =>
      'حدث خطأ أثناء التعرف على الكلام، حاول مرة أخرى';

  @override
  String get somethingWentWrongTitle => 'حدث خطأ غير متوقع';

  @override
  String get saved => 'المحفوظة';

  @override
  String get suggested => 'المقترحة';

  @override
  String get microphonePermissionDenied =>
      'يجب السماح بالوصول إلى الميكروفون لبدء التسجيل.';

  @override
  String get audioRecordingError => 'حدث خطأ أثناء تسجيل الصوت.';

  @override
  String get homeSearchHint => 'اسم السورة';

  @override
  String get mostRecently => 'آخر ما قرأت';

  @override
  String get surahsList => 'قائمة السور';

  @override
  String get noDailyWird => 'لم تحدد وردك اليومي بعد';

  @override
  String get setDailyWird => 'تحديد الورد اليومي';

  @override
  String get completedToday => 'أتممت ورد اليوم، تقبل الله';

  @override
  String get notCompletedToday => 'لم تُكمل ورد اليوم بعد';

  @override
  String get dailyWirdCompleted => 'مكتمل';

  @override
  String get dailyWirdRemaining => 'لم يكتمل';

  @override
  String surahVerses(String surahName, String start, String end) {
    return 'سورة $surahName • الآيات $start - $end';
  }

  @override
  String get dailyWirdCompleteTitle => 'إكمال الورد';

  @override
  String get dailyWirdCompleteMessage =>
      'هل انتهيت من قراءة وتكرار الآيات المحددة؟';

  @override
  String get confirmCompletion => 'تأكيد الإكمال';

  @override
  String get dailyWirdCompletionError =>
      'تعذر تسجيل إكمال الورد. حاول مرة أخرى.';

  @override
  String get aiDailyWirdSupportedRange =>
      'التسميع الذكي يدعم حاليًا سورة الفاتحة من الآية 1 إلى 7 فقط.';

  @override
  String get analyzingRecitation => 'جاري تحليل التسميع...';

  @override
  String get recitationAnalysisError => 'تعذر تحليل التسميع. حاول مرة أخرى.';

  @override
  String get recitationMissingWord => 'كلمة لم يتم سماعها';

  @override
  String get recitationPronunciationDifference => 'اختلاف في نطق الكلمة';

  @override
  String recitationExpectedWordHint(String word) {
    return 'الكلمة المتوقعة: $word';
  }

  @override
  String recitationExpectedAndRecordedHint(String expected, String recorded) {
    return 'المتوقع: $expected - المسموع: $recorded';
  }

  @override
  String get recitationTajweedGuidanceTitle => 'إرشادات التجويد';

  @override
  String get recitationTajweedGuidanceDescription =>
      'راجع أحكام التجويد لتحسين نطقك.';

  @override
  String get recitationRepetitionGuidanceTitle => 'جدول المراجعة';

  @override
  String get recitationRepetitionGuidanceDescription =>
      'كرر الآيات بانتظام لتحسين حفظك.';

  @override
  String get recitationPerformanceLabel => 'تقييم الأداء';

  @override
  String get recitationExcellent => 'ممتاز';

  @override
  String get recitationVeryGood => 'جيد جدًا';

  @override
  String get recitationGood => 'جيد';

  @override
  String get recitationNeedsReview => 'يحتاج إلى مراجعة';

  @override
  String get recitationCorrectWords => 'كلمات صحيحة';

  @override
  String get recitationIncorrectWords => 'كلمات خاطئة';

  @override
  String get recitationMissingWords => 'كلمات ناقصة';

  @override
  String get recitationCorrectPerformance => 'أداء صحيح';

  @override
  String get recitationNeedsReviewDescription => 'تحتاج مراجعة';

  @override
  String get recitationNeedsCompletion => 'تحتاج إكمال';

  @override
  String get recitationAlertBadge => 'تنبيه';

  @override
  String get recitationApprovalFailed => 'تعذر اعتماد النتيجة';

  @override
  String get recitationApprovalFailedMessage =>
      'تأكد أن التقرير يطابق الورد اليومي المحدد.';

  @override
  String get recitationWordByWordAnalysis => 'تحليل التسميع كلمة بكلمة';

  @override
  String get recitationTapWordToListen => 'اضغط على الكلمة للاستماع';

  @override
  String get recitationCorrectPronunciation => 'نطق سليم';

  @override
  String get recitationTajweedOrHesitationWarning => 'تنبيه تجويد / تردد';

  @override
  String get recitationSkippedPosition => 'موضع متروك';

  @override
  String get emptyRecording => 'لم يتم تسجيل صوت. حاول التسجيل مرة أخرى.';

  @override
  String get liveRecitationTitle => 'تسميع صوتي مباشر';

  @override
  String ayahRange(int start, int end) {
    return 'من الآية $start إلى الآية $end';
  }

  @override
  String get recitationAccuracyLabel => 'درجة الإتقان';

  @override
  String get radioSearchHint => 'ابحث عن إذاعة أو قارئ...';

  @override
  String get noSearchResultsTitle => 'لا توجد نتائج';

  @override
  String get noSearchResultsMessage =>
      'لم نعثر على أي نتائج مطابقة لبحثك. جرب البحث باسم آخر.';
}
