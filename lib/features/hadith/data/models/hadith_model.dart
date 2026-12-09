import 'package:islami/core/utils/functions/arabic_ordinal_function.dart';
import 'package:islami/features/hadith/domain/entities/hadith_entity.dart';

class HadithModel extends HadithEntity {
  const HadithModel({
    required super.id,
    required super.title,
    required super.content,
    required super.reference,
  });

  /// بيحوّل عنصر من API الأربعين النووية:
  /// `{ "hadithnumber": 1, "arabicnumber": 1, "text": "..." }`
  factory HadithModel.fromJson(Map<String, dynamic> json) {
    final number = _toInt(json['hadithnumber'] ?? json['arabicnumber']);
    final text = (json['text'] as String? ?? '').trim();

    return HadithModel(
      id: number,
      title: 'الحديث ${ArabicOrdinalFunction.getOrdinal(number)}',
      content: text,
      reference: 'الأربعون النووية - حديث رقم $number',
    );
  }

  static int _toInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse('$value') ?? 0;
  }
}