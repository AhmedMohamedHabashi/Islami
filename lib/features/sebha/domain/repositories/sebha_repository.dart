import 'package:islami/features/sebha/domain/entities/zekr_entity.dart';

abstract class SebhaRepository {
  Future<List<ZekrEntity>> getAzkar();
}
