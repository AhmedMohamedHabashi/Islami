import 'package:injectable/injectable.dart';
import 'package:islami/features/sebha/domain/entities/zekr_entity.dart';
import 'package:islami/features/sebha/domain/repositories/sebha_repository.dart';

@lazySingleton
class GetAzkarUseCase {
  const GetAzkarUseCase(this._repository);

  final SebhaRepository _repository;

  Future<List<ZekrEntity>> call() => _repository.getAzkar();
}
