import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class RecitationRemoteDataSource {
  final Dio dio;

  RecitationRemoteDataSource(@Named('recitationDio') this.dio);

  Future<Map<String, dynamic>> checkRecitation({
    required List<int> audioBytes,
    required int startAyah,
    required int endAyah,
  }) async {
    final formData = FormData.fromMap({
      'audio': MultipartFile.fromBytes(audioBytes, filename: 'recitation.wav'),
      'start_ayah': startAyah,
      'end_ayah': endAyah,
    });

    final response = await dio.post('api/v1/recitation/check', data: formData);

    return Map<String, dynamic>.from(response.data);
  }
}
