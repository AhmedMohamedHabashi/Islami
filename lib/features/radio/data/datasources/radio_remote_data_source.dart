import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/api/endpoints.dart';
import 'package:islami/core/errors/dio_exception_handler.dart';
import '../models/radio_station_model.dart';
import '../models/reciter_model.dart';

@LazySingleton()
class RadioRemoteDataSource {
  final Dio dio;

  RadioRemoteDataSource(@Named('radioDio') this.dio);

  Future<List<ReciterModel>> getReciters(String language) async {
    try {
      final response = await dio.get(
        '/${Endpoints.recitersTab}',
        queryParameters: {'language': language},
      );

      final list = response.data['reciters'] as List;
      return list
          .map((e) => ReciterModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      DioExceptionHandler.handle(e);
    }
  }

  Future<List<RadioStationModel>> getRadios(String language) async {
    try {
      final response = await dio.get(
        '/${Endpoints.radiosTab}',
        queryParameters: {'language': language},
      );

      final list = response.data['radios'] as List;
      return list
          .map((e) => RadioStationModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      DioExceptionHandler.handle(e);
    }
  }
}
