import 'package:equatable/equatable.dart';

/// الكيان الأساسي للحديث (طبقة الـ domain – مفيش أي اعتماد على الـ data).
class HadithEntity extends Equatable {
  const HadithEntity({
    required this.id,
    required this.title,
    required this.content,
    required this.reference,
  });

  final int id;

  /// عنوان الكارت، مثال: «الحديث الأول».
  final String title;

  /// نص الحديث.
  final String content;

  /// الراوي / التخريج، مثال: «رواه البخاري ومسلم».
  final String reference;

  @override
  List<Object?> get props => [id, title, content, reference];
}
