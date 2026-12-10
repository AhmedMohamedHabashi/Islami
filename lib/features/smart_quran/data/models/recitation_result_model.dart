import '../../domain/entities/recitation_report.dart';

class RecitationResultModel {
  final String spokenText;
  final bool hasErrors;
  final List<RecitationAyahResultModel> verses;

  const RecitationResultModel({
    required this.spokenText,
    required this.hasErrors,
    required this.verses,
  });

  factory RecitationResultModel.fromJson(Map<String, dynamic> json) {
    return RecitationResultModel(
      spokenText: json['spoken_text'] as String? ?? '',
      hasErrors: json['has_errors'] as bool? ?? false,
      verses: (json['verses'] as List<dynamic>? ?? [])
          .map(
            (verse) => RecitationAyahResultModel.fromJson(
              Map<String, dynamic>.from(verse as Map),
            ),
          )
          .toList(),
    );
  }

  RecitationReport toReport({
    required String surahName,
    required int startAyah,
    required int endAyah,
  }) {
    var nextWordId = 0;
    final alerts = <RecitationWordAlert>[];

    final selectedVerses = verses.where(
      (verse) => verse.ayahNumber >= startAyah && verse.ayahNumber <= endAyah,
    );

    final ayahs = selectedVerses.map((verse) {
      final words = verse.words.map((word) {
        final wordId = nextWordId++;

        final status = switch (word.type) {
          'correct' => RecitationWordStatus.correct,
          'missing' => RecitationWordStatus.missing,
          'incorrect' => RecitationWordStatus.warning,
          _ => RecitationWordStatus.warning,
        };

        final expected = word.expected ?? word.spoken ?? '';
        final recorded = word.spoken ?? '';

        if (status != RecitationWordStatus.correct) {
          alerts.add(
            RecitationWordAlert(
              wordId: wordId,
              ayahNumber: verse.ayahNumber,
              ruleName: status == RecitationWordStatus.missing
                  ? 'كلمة لم يتم سماعها'
                  : 'اختلاف في نطق الكلمة',
              correctText: expected,
              recordedText: recorded,
              correctHint: status == RecitationWordStatus.missing
                  ? 'الكلمة المتوقعة: $expected'
                  : 'المتوقع: $expected - المسموع: $recorded',
            ),
          );
        }

        return RecitationWord(id: wordId, text: expected, status: status);
      }).toList();

      return RecitationAyah(ayahNumber: verse.ayahNumber, words: words);
    }).toList();

    return RecitationReport(
      surahName: surahName,
      startAyah: startAyah,
      endAyah: endAyah,
      ayahs: ayahs,
      alerts: alerts,
      guidance: const [
        RecitationGuidance(
          type: RecitationGuidanceType.repetitionSchedule,
          title: 'مراجعة الكلمات',
          description: 'راجع الكلمات التي ظهر فيها اختلاف، ثم أعد التسميع.',
        ),
      ],
    );
  }
}

class RecitationAyahResultModel {
  final int ayahNumber;
  final String expectedVerse;
  final List<RecitationWordResultModel> words;

  const RecitationAyahResultModel({
    required this.ayahNumber,
    required this.expectedVerse,
    required this.words,
  });

  factory RecitationAyahResultModel.fromJson(Map<String, dynamic> json) {
    return RecitationAyahResultModel(
      ayahNumber: json['ayah_number'] as int? ?? 0,
      expectedVerse: json['expected_verse'] as String? ?? '',
      words: (json['words'] as List<dynamic>? ?? [])
          .map(
            (word) => RecitationWordResultModel.fromJson(
              Map<String, dynamic>.from(word as Map),
            ),
          )
          .toList(),
    );
  }
}

class RecitationWordResultModel {
  final String? expected;
  final String? spoken;
  final String type;

  const RecitationWordResultModel({
    required this.expected,
    required this.spoken,
    required this.type,
  });

  factory RecitationWordResultModel.fromJson(Map<String, dynamic> json) {
    return RecitationWordResultModel(
      expected: json['expected'] as String?,
      spoken: json['spoken'] as String?,
      type: json['type'] as String? ?? 'incorrect',
    );
  }
}
