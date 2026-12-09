import 'package:equatable/equatable.dart';

/// Where the user is now: which zekr and how many times he said it.
class SebhaProgressEntity extends Equatable {
  const SebhaProgressEntity({this.zekrIndex = 0, this.counter = 0});

  final int zekrIndex;
  final int counter;

  @override
  List<Object?> get props => [zekrIndex, counter];
}
