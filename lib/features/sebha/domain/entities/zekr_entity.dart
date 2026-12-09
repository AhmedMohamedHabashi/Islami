import 'package:equatable/equatable.dart';

class ZekrEntity extends Equatable {
  const ZekrEntity({required this.text});

  final String text;

  @override
  List<Object?> get props => [text];
}
