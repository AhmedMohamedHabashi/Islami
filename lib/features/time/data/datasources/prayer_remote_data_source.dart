import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/api/endpoints.dart';
import 'package:islami/core/errors/dio_exception_handler.dart';
import 'package:islami/core/errors/exceptions.dart';
import '../models/prayer_times_model.dart';

@LazySingleton()
class PrayerRemoteDataSource {
  final Dio dio;

  PrayerRemoteDataSource(@Named('prayerDio') this.dio);

  Future<PrayerTimesModel> getPrayerTimes({
    required double latitude,
    required double longitude,
    required String date,
  }) async {
    try {
      final response = await dio.get(
        '/${Endpoints.prayerTimings}/$date',
        queryParameters: {'latitude': latitude, 'longitude': longitude},
      );

      if (response.statusCode == 200) {
        final responseData = response.data is Map
            ? Map<String, dynamic>.from(response.data as Map)
            : <String, dynamic>{};

        return PrayerTimesModel.fromJson(responseData);
      } else {
        throw ServerException(statusCode: response.statusCode);
      }
    } on DioException catch (e) {
      DioExceptionHandler.handle(e);
    }
  }
}
