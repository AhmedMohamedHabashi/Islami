import 'package:injectable/injectable.dart';
import 'package:islami/core/utils/helpers/error_handler.dart';
import 'package:islami/features/smart_quran/domain/entities/recitation_report.dart';
import 'package:islami/features/smart_quran/domain/repo/recitation_repository.dart';

import '../datasources/recitation_remote_data_source.dart';
import '../models/recitation_result_model.dart';

@LazySingleton(as: RecitationRepository)
class RecitationRepositoryImpl implements RecitationRepository {
  final RecitationRemoteDataSource remoteDataSource;

  RecitationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<RecitationReport> checkRecitation({
    required List<int> audioBytes,
    required String surahName,
    required int startAyah,
    required int endAyah,
  }) {
    return ErrorHandler.handleErrors(() async {
      final response = await remoteDataSource.checkRecitation(
        audioBytes: audioBytes,
        startAyah: startAyah,
        endAyah: endAyah,
      );

      final result = RecitationResultModel.fromJson(response);

      return result.toReport(
        surahName: surahName,
        startAyah: startAyah,
        endAyah: endAyah,
      );
    });
  }
}
