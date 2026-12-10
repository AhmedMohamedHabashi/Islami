import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/api/endpoints.dart';
import 'package:islami/core/errors/dio_exception_handler.dart';
import 'package:islami/core/errors/exceptions.dart';
import 'package:islami/features/hadith/data/models/hadith_model.dart';

@LazySingleton()
class HadithRemoteDataSource {
  final Dio dio;

  HadithRemoteDataSource(@Named('hadithDio') this.dio);

  Future<List<HadithModel>> fetchHadiths() async {
    try {
      final response = await dio.get(Endpoints.hadithItems);

      if (response.statusCode != 200) {
        throw ServerException(statusCode: response.statusCode);
      }

      // الـ CDN ممكن يرجّع الـ JSON كـ String حسب الـ content-type.
      final dynamic body = response.data is String
          ? jsonDecode(response.data as String)
          : response.data;

      final dynamic items = body is Map<String, dynamic> ? body['hadiths'] : null;
      if (items is! List) {
        throw const ServerException();
      }

      final hadiths = items
          .whereType<Map<String, dynamic>>()
          .map(HadithModel.fromJson)
          .where((h) => h.content.isNotEmpty)
          .toList();

      if (hadiths.isEmpty) {
        throw const ServerException();
      }

      return hadiths;
    } on DioException catch (e) {
      DioExceptionHandler.handle(e);
    } on FormatException {
      throw const ServerException();
    }
  }
}
