import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/api/endpoints.dart';
import 'package:islami/core/errors/dio_exception_handler.dart';
import 'package:islami/core/errors/exceptions.dart';
import 'package:islami/features/azkar/data/models/zekr_model.dart';

@LazySingleton()
class AzkarRemoteDataSource {
  final Dio dio;

  AzkarRemoteDataSource(@Named('azkarDio') this.dio);

  Future<List<ZekrModel>> fetchAllAzkar() async {
    try {
      final response = await dio.get(Endpoints.azkarItems);

      if (response.statusCode == 200) {
        final responseData = response.data is Map
            ? Map<String, dynamic>.from(response.data as Map)
            : <String, dynamic>{};

        final List<dynamic> data =
            (responseData['items'] as List<dynamic>?) ?? <dynamic>[];

        return data
            .map(
              (json) =>
                  ZekrModel.fromJson(Map<String, dynamic>.from(json as Map)),
            )
            .toList();
      } else {
        throw ServerException(statusCode: response.statusCode);
      }
    } on DioException catch (e) {
      DioExceptionHandler.handle(e);
    }
  }
}
