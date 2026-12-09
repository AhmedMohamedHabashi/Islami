import 'package:equatable/equatable.dart';

class AzanScheduleEntity extends Equatable {
  final int id;
  final String prayerName;
  final DateTime scheduledTime;
  final bool isFajr;

  const AzanScheduleEntity({
    required this.id,
    required this.prayerName,
    required this.scheduledTime,
    required this.isFajr,
  });

  @override
  List<Object?> get props => [id, prayerName, scheduledTime, isFajr];
}
