import 'package:equatable/equatable.dart';
import '../enums/recitation_enums.dart';

class RecitationReport extends Equatable {
  final String surahName;
  final int startAyah;
  final int endAyah;
  final List<RecitationAyah> ayahs;
  final List<RecitationWordAlert> alerts;
  final List<RecitationGuidance> guidance;

  const RecitationReport({
    required this.surahName,
    required this.startAyah,
    required this.endAyah,
    required this.ayahs,
    required this.alerts,
    required this.guidance,
  });

  int get totalWordCount =>
      ayahs.fold(0, (total, ayah) => total + ayah.words.length);

  int get correctWordCount => ayahs.fold(
    0,
    (total, ayah) =>
        total +
        ayah.words
            .where((word) => word.status == RecitationWordStatus.correct)
            .length,
  );

  int get incorrectWordCount => ayahs.fold(
    0,
    (total, ayah) =>
        total +
        ayah.words
            .where((word) => word.status == RecitationWordStatus.warning)
            .length,
  );

  int get missingWordCount => ayahs.fold(
    0,
    (total, ayah) =>
        total +
        ayah.words
            .where((word) => word.status == RecitationWordStatus.missing)
            .length,
  );

  int get accuracyPercentage {
    if (totalWordCount == 0) return 0;

    return ((correctWordCount / totalWordCount) * 100).round();
  }

  RecitationPerformance get performance {
    if (accuracyPercentage >= 95) {
      return RecitationPerformance.excellent;
    }

    if (accuracyPercentage >= 85) {
      return RecitationPerformance.veryGood;
    }

    if (accuracyPercentage >= 70) {
      return RecitationPerformance.good;
    }

    return RecitationPerformance.needsReview;
  }

  RecitationWordAlert? alertFor(int wordId) {
    for (final alert in alerts) {
      if (alert.wordId == wordId) return alert;
    }
    return null;
  }

  RecitationWord? wordById(int wordId) {
    for (final ayah in ayahs) {
      for (final word in ayah.words) {
        if (word.id == wordId) return word;
      }
    }
    return null;
  }

  @override
  List<Object?> get props => [
    surahName,
    startAyah,
    endAyah,
    ayahs,
    alerts,
    guidance,
  ];
}

class RecitationAyah extends Equatable {
  final int ayahNumber;
  final List<RecitationWord> words;

  const RecitationAyah({required this.ayahNumber, required this.words});

  @override
  List<Object?> get props => [ayahNumber, words];
}

class RecitationWord extends Equatable {
  final int id;
  final String text;
  final RecitationWordStatus status;

  const RecitationWord({
    required this.id,
    required this.text,
    this.status = RecitationWordStatus.correct,
  });

  @override
  List<Object?> get props => [id, text, status];
}

class RecitationWordAlert extends Equatable {
  final int wordId;
  final int ayahNumber;
  final RecitationWordIssueType issueType;
  final String correctText;
  final String recordedText;
  final String? correctAudioUrl;
  final String? recordedAudioUrl;

  const RecitationWordAlert({
    required this.wordId,
    required this.ayahNumber,
    required this.issueType,
    required this.correctText,
    required this.recordedText,
    this.correctAudioUrl,
    this.recordedAudioUrl,
  });

  @override
  List<Object?> get props => [
    wordId,
    ayahNumber,
    issueType,
    correctText,
    recordedText,
    correctAudioUrl,
    recordedAudioUrl,
  ];
}

class RecitationGuidance extends Equatable {
  final RecitationGuidanceType type;

  const RecitationGuidance({required this.type});

  @override
  List<Object?> get props => [type];
}
