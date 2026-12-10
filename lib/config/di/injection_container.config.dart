// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../core/api/network_info.dart' as _i633;
import '../../core/api/network_info_impl.dart' as _i150;
import '../../core/services/audio_interruption_service.dart' as _i351;
import '../../core/services/location_service.dart' as _i752;
import '../../features/azkar/domain/usecases/get_zkars_by_category_usecase.dart'
    as _i476;
import '../../features/azkar/presentaion/cubit/azkar/azkar_details_cubit.dart'
    as _i870;
import '../../features/daily_wird/data/datasources/daily_wird_local_data_source.dart'
    as _i345;
import '../../features/daily_wird/data/repositories/daily_wird_repository_impl.dart'
    as _i738;
import '../../features/daily_wird/domain/repositories/daily_wird_repository.dart'
    as _i371;
import '../../features/daily_wird/domain/usecases/complete_daily_wird_usecase.dart'
    as _i141;
import '../../features/daily_wird/domain/usecases/get_daily_wird_usecase.dart'
    as _i602;
import '../../features/daily_wird/domain/usecases/save_daily_wird_usecase.dart'
    as _i699;
import '../../features/daily_wird/presentation/cubit/daily_wird_cubit.dart'
    as _i422;
import '../../features/hadith/data/datasources/hadith_remote_data_source.dart'
    as _i48;
import '../../features/hadith/data/repositories/hadith_repository_impl.dart'
    as _i570;
import '../../features/hadith/domain/repositories/hadith_repository.dart'
    as _i1050;
import '../../features/hadith/domain/usecases/get_hadiths_usecase.dart'
    as _i209;
import '../../features/hadith/presentation/cubit/hadith_cubit.dart' as _i750;
import '../../features/radio/data/datasources/radio_remote_data_source.dart'
    as _i230;
import '../../features/radio/data/repositories/radio_repository_impl.dart'
    as _i960;
import '../../features/radio/domain/repositories/radio_repository.dart'
    as _i242;
import '../../features/radio/domain/usecases/get_radios_use_case.dart'
    as _i1001;
import '../../features/radio/domain/usecases/get_reciters_use_case.dart'
    as _i958;
import '../../features/radio/presentation/cubit/radio_cubit.dart' as _i904;
import '../../features/sebha/data/datasources/sebha_local_data_source.dart'
    as _i699;
import '../../features/sebha/data/repositories/sebha_repository_impl.dart'
    as _i110;
import '../../features/sebha/domain/repositories/sebha_repository.dart'
    as _i294;
import '../../features/sebha/domain/usecases/get_azkar_usecase.dart' as _i788;
import '../../features/sebha/domain/usecases/increment_sebha_counter_usecase.dart'
    as _i1067;
import '../../features/sebha/presentation/cubit/sebha_cubit.dart' as _i702;
import '../../features/smart_quran/data/datasources/audio_recording_data_source.dart'
    as _i669;
import '../../features/smart_quran/data/datasources/recitation_remote_data_source.dart'
    as _i204;
import '../../features/smart_quran/data/datasources/surah_remote_data_source.dart'
    as _i40;
import '../../features/smart_quran/data/repo/audio_recording_repository_impl.dart'
    as _i700;
import '../../features/smart_quran/data/repo/recitation_repository_impl.dart'
    as _i291;
import '../../features/smart_quran/data/repo/smart_quran_repository_impl.dart'
    as _i788;
import '../../features/smart_quran/domain/repo/audio_recording_repository.dart'
    as _i135;
import '../../features/smart_quran/domain/repo/recitation_repository.dart'
    as _i1057;
import '../../features/smart_quran/domain/repo/smart_quran_repository.dart'
    as _i1005;
import '../../features/smart_quran/domain/usecases/check_recitation_usecase.dart'
    as _i433;
import '../../features/smart_quran/domain/usecases/get_ayah_audio_urls_usecase.dart'
    as _i750;
import '../../features/smart_quran/domain/usecases/get_ayahs_usecase.dart'
    as _i705;
import '../../features/smart_quran/domain/usecases/get_surahs_usecase.dart'
    as _i1059;
import '../../features/smart_quran/presentation/cubit/recitation/recitation_cubit.dart'
    as _i606;
import '../../features/smart_quran/presentation/cubit/surah_selection/smart_quran_cubit.dart'
    as _i867;
import '../../features/time/data/datasources/azkar_remote_data_source.dart'
    as _i154;
import '../../features/time/data/datasources/prayer_remote_data_source.dart'
    as _i545;
import '../../features/time/data/repositories/azan_scheduler_repository_lmpl.dart'
    as _i390;
import '../../features/time/data/repositories/azkar_repository_lmpl.dart'
    as _i721;
import '../../features/time/data/repositories/prayer_times_repository_impl.dart'
    as _i380;
import '../../features/time/domain/repositories/azan_scheduler_repository.dart'
    as _i584;
import '../../features/time/domain/repositories/azkar_repository.dart' as _i722;
import '../../features/time/domain/repositories/prayer_times_repository.dart'
    as _i591;
import '../../features/time/domain/usecases/get_azkar_categories_usecase.dart'
    as _i1028;
import '../../features/time/domain/usecases/get_prayer_header_use_case.dart'
    as _i285;
import '../../features/time/domain/usecases/get_prayer_times_list_use_case.dart'
    as _i406;
import '../../features/time/domain/usecases/schedule_azan_usecase.dart'
    as _i503;
import '../../features/time/presentation/cubit/azkar/oazkar_cubit.dart'
    as _i558;
import '../../features/time/presentation/cubit/prayer_times/prayer_times_cubit.dart'
    as _i943;
import 'modules/register_module.dart' as _i911;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final registerModule = _$RegisterModule();
  gh.lazySingleton<_i895.Connectivity>(() => registerModule.connectivity);
  gh.lazySingleton<_i351.AudioInterruptionService>(
    () => _i351.AudioInterruptionService(),
  );
  gh.lazySingleton<_i752.LocationService>(() => _i752.LocationService());
  gh.lazySingleton<_i1067.IncrementSebhaCounterUseCase>(
    () => const _i1067.IncrementSebhaCounterUseCase(),
  );
  gh.lazySingleton<_i669.AudioRecordingDataSource>(
    () => _i669.AudioRecordingDataSource(),
  );
  gh.lazySingleton<_i345.DailyWirdLocalDataSource>(
    () => _i345.DailyWirdLocalDataSourceImpl(),
  );
  gh.lazySingleton<_i633.NetworkInfo>(
    () => _i150.NetworkInfoImpl(gh<_i895.Connectivity>()),
  );
  gh.lazySingleton<_i361.Dio>(
    () => registerModule.azkarDio,
    instanceName: 'azkarDio',
  );
  gh.lazySingleton<_i154.AzkarRemoteDataSource>(
    () => _i154.AzkarRemoteDataSource(gh<_i361.Dio>(instanceName: 'azkarDio')),
  );
  gh.lazySingleton<_i361.Dio>(
    () => registerModule.dio,
    instanceName: 'prayerDio',
  );
  gh.lazySingleton<_i361.Dio>(
    () => registerModule.radioDio,
    instanceName: 'radioDio',
  );
  gh.lazySingleton<_i135.AudioRecordingRepository>(
    () => _i700.AudioRecordingRepositoryImpl(
      dataSource: gh<_i669.AudioRecordingDataSource>(),
    ),
  );
  gh.lazySingleton<_i361.Dio>(
    () => registerModule.recitationDio,
    instanceName: 'recitationDio',
  );
  gh.lazySingleton<_i584.AzanSchedulerRepository>(
    () => _i390.AzanSchedulerRepositoryImpl(),
  );
  gh.lazySingleton<_i361.Dio>(
    () => registerModule.hadithDio,
    instanceName: 'hadithDio',
  );
  gh.lazySingleton<_i361.Dio>(
    () => registerModule.smartQuranDio,
    instanceName: 'smartQuranDio',
  );
  gh.lazySingleton<_i699.SebhaLocalDataSource>(
    () => _i699.SebhaLocalDataSourceImpl(),
  );
  gh.lazySingleton<_i48.HadithRemoteDataSource>(
    () => _i48.HadithRemoteDataSource(gh<_i361.Dio>(instanceName: 'hadithDio')),
  );
  gh.lazySingleton<_i503.ScheduleAzanUseCase>(
    () => _i503.ScheduleAzanUseCase(gh<_i584.AzanSchedulerRepository>()),
  );
  gh.lazySingleton<_i545.PrayerRemoteDataSource>(
    () =>
        _i545.PrayerRemoteDataSource(gh<_i361.Dio>(instanceName: 'prayerDio')),
  );
  gh.lazySingleton<_i204.RecitationRemoteDataSource>(
    () => _i204.RecitationRemoteDataSource(
      gh<_i361.Dio>(instanceName: 'recitationDio'),
    ),
  );
  gh.lazySingleton<_i230.RadioRemoteDataSource>(
    () => _i230.RadioRemoteDataSource(gh<_i361.Dio>(instanceName: 'radioDio')),
  );
  gh.lazySingleton<_i371.DailyWirdRepository>(
    () => _i738.DailyWirdRepositoryImpl(
      localDataSource: gh<_i345.DailyWirdLocalDataSource>(),
    ),
  );
  gh.lazySingleton<_i722.AzkarRepository>(
    () => _i721.AzkarRepositoryImpl(
      remoteDataSource: gh<_i154.AzkarRemoteDataSource>(),
    ),
  );
  gh.lazySingleton<_i40.SurahRemoteDataSource>(
    () => _i40.SurahRemoteDataSource(
      dio: gh<_i361.Dio>(instanceName: 'smartQuranDio'),
    ),
  );
  gh.lazySingleton<_i294.SebhaRepository>(
    () => _i110.SebhaRepositoryImpl(local: gh<_i699.SebhaLocalDataSource>()),
  );
  gh.lazySingleton<_i788.GetAzkarUseCase>(
    () => _i788.GetAzkarUseCase(gh<_i294.SebhaRepository>()),
  );
  gh.lazySingleton<_i476.GetZkarsByCategoryUseCase>(
    () => _i476.GetZkarsByCategoryUseCase(gh<_i722.AzkarRepository>()),
  );
  gh.lazySingleton<_i1028.GetAzkarCategoriesUseCase>(
    () => _i1028.GetAzkarCategoriesUseCase(gh<_i722.AzkarRepository>()),
  );
  gh.factory<_i558.AzkarCubit>(
    () => _i558.AzkarCubit(
      getAzkarCategoriesUseCase: gh<_i1028.GetAzkarCategoriesUseCase>(),
    ),
  );
  gh.lazySingleton<_i591.PrayerTimesRepository>(
    () => _i380.PrayerTimesRepositoryImpl(
      remoteDataSource: gh<_i545.PrayerRemoteDataSource>(),
    ),
  );
  gh.lazySingleton<_i141.CompleteDailyWirdUseCase>(
    () => _i141.CompleteDailyWirdUseCase(gh<_i371.DailyWirdRepository>()),
  );
  gh.lazySingleton<_i602.GetDailyWirdUseCase>(
    () => _i602.GetDailyWirdUseCase(gh<_i371.DailyWirdRepository>()),
  );
  gh.lazySingleton<_i699.SaveDailyWirdUseCase>(
    () => _i699.SaveDailyWirdUseCase(gh<_i371.DailyWirdRepository>()),
  );
  gh.lazySingleton<_i242.RadioRepository>(
    () => _i960.RadioRepositoryImpl(
      remoteDataSource: gh<_i230.RadioRemoteDataSource>(),
    ),
  );
  gh.factory<_i702.SebhaCubit>(
    () => _i702.SebhaCubit(
      getAzkar: gh<_i788.GetAzkarUseCase>(),
      incrementCounter: gh<_i1067.IncrementSebhaCounterUseCase>(),
    ),
  );
  gh.lazySingleton<_i1050.HadithRepository>(
    () => _i570.HadithRepositoryImpl(
      remoteDataSource: gh<_i48.HadithRemoteDataSource>(),
    ),
  );
  gh.lazySingleton<_i1057.RecitationRepository>(
    () => _i291.RecitationRepositoryImpl(
      remoteDataSource: gh<_i204.RecitationRemoteDataSource>(),
    ),
  );
  gh.factory<_i422.DailyWirdCubit>(
    () => _i422.DailyWirdCubit(
      getDailyWirdUseCase: gh<_i602.GetDailyWirdUseCase>(),
      saveDailyWirdUseCase: gh<_i699.SaveDailyWirdUseCase>(),
      completeDailyWirdUseCase: gh<_i141.CompleteDailyWirdUseCase>(),
    ),
  );
  gh.lazySingleton<_i1005.SmartQuranRepository>(
    () => _i788.SmartQuranRepositoryImpl(
      remoteDataSource: gh<_i40.SurahRemoteDataSource>(),
    ),
  );
  gh.factory<_i870.AzkarDetailsCubit>(
    () => _i870.AzkarDetailsCubit(gh<_i476.GetZkarsByCategoryUseCase>()),
  );
  gh.lazySingleton<_i285.GetPrayerHeaderUseCase>(
    () => _i285.GetPrayerHeaderUseCase(gh<_i591.PrayerTimesRepository>()),
  );
  gh.lazySingleton<_i406.GetPrayerTimesListUseCase>(
    () => _i406.GetPrayerTimesListUseCase(gh<_i591.PrayerTimesRepository>()),
  );
  gh.lazySingleton<_i433.CheckRecitationUseCase>(
    () => _i433.CheckRecitationUseCase(
      repository: gh<_i1057.RecitationRepository>(),
    ),
  );
  gh.factory<_i943.PrayerTimesCubit>(
    () => _i943.PrayerTimesCubit(
      getPrayerHeaderUseCase: gh<_i285.GetPrayerHeaderUseCase>(),
      getPrayerTimesListUseCase: gh<_i406.GetPrayerTimesListUseCase>(),
      scheduleAzanUseCase: gh<_i503.ScheduleAzanUseCase>(),
      locationService: gh<_i752.LocationService>(),
    ),
  );
  gh.lazySingleton<_i1001.GetRadiosUseCase>(
    () => _i1001.GetRadiosUseCase(gh<_i242.RadioRepository>()),
  );
  gh.lazySingleton<_i958.GetRecitersUseCase>(
    () => _i958.GetRecitersUseCase(gh<_i242.RadioRepository>()),
  );
  gh.lazySingleton<_i209.GetHadithsUseCase>(
    () => _i209.GetHadithsUseCase(gh<_i1050.HadithRepository>()),
  );
  gh.factory<_i750.HadithCubit>(
    () => _i750.HadithCubit(gh<_i209.GetHadithsUseCase>()),
  );
  gh.lazySingleton<_i750.GetAyahAudioUrlsUseCase>(
    () => _i750.GetAyahAudioUrlsUseCase(
      repository: gh<_i1005.SmartQuranRepository>(),
    ),
  );
  gh.lazySingleton<_i705.GetAyahsUseCase>(
    () => _i705.GetAyahsUseCase(repository: gh<_i1005.SmartQuranRepository>()),
  );
  gh.lazySingleton<_i1059.GetSurahsUseCase>(
    () =>
        _i1059.GetSurahsUseCase(repository: gh<_i1005.SmartQuranRepository>()),
  );
  gh.factory<_i904.RadioCubit>(
    () => _i904.RadioCubit(
      gh<_i958.GetRecitersUseCase>(),
      gh<_i1001.GetRadiosUseCase>(),
      gh<_i633.NetworkInfo>(),
      gh<_i351.AudioInterruptionService>(),
    ),
  );
  gh.factory<_i867.SmartQuranCubit>(
    () =>
        _i867.SmartQuranCubit(getSurahsUseCase: gh<_i1059.GetSurahsUseCase>()),
  );
  gh.factory<_i606.RecitationCubit>(
    () => _i606.RecitationCubit(
      getAyahsUseCase: gh<_i705.GetAyahsUseCase>(),
      getAyahAudioUrlsUseCase: gh<_i750.GetAyahAudioUrlsUseCase>(),
      audioRecordingRepository: gh<_i135.AudioRecordingRepository>(),
      checkRecitationUseCase: gh<_i433.CheckRecitationUseCase>(),
    ),
  );
  return getIt;
}

class _$RegisterModule extends _i911.RegisterModule {}
