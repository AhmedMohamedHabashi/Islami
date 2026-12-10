import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/api/api_constants.dart';
import 'package:islami/core/api/dio_factory.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  Connectivity get connectivity => Connectivity();

  @lazySingleton
  @Named('prayerDio')
  Dio get dio => DioFactory.createDio(ApiConstants.prayerTimesBaseUrl);

  @lazySingleton
  @Named('azkarDio')
  Dio get azkarDio => DioFactory.createDio(ApiConstants.azkarBaseUrl);

  @lazySingleton
  @Named('smartQuranDio')
  Dio get smartQuranDio => DioFactory.createDio(ApiConstants.smartquranBaseUrl);

  @lazySingleton
  @Named('hadithDio')
  Dio get hadithDio => DioFactory.createDio(ApiConstants.hadithBaseUrl);

  @lazySingleton
  @Named('radioDio')
  Dio get radioDio => DioFactory.createDio(ApiConstants.radioBaseUrl);

  @lazySingleton
  @Named('recitationDio')
  Dio get recitationDio => DioFactory.createDio(ApiConstants.recitationBaseUrl);
}
