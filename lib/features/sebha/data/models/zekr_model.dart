import 'package:islami/features/sebha/domain/entities/zekr_entity.dart';

class ZekrModel extends ZekrEntity {
  const ZekrModel({required super.text});

  factory ZekrModel.fromJson(Map<String, dynamic> json) {
    return ZekrModel(text: json['text'] as String);
  }

  Map<String, dynamic> toJson() => {'text': text};
}
