import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/errors/app_errors.dart';
import 'package:islami/core/errors/failures.dart';
import 'package:islami/core/services/location_service.dart';
import 'package:islami/core/utils/functions/PrayerTimeFunction.dart';
import 'package:islami/core/utils/functions/azan_audio_function.dart';
import 'package:islami/features/time/domain/entities/prayer_time_entity.dart';
import 'package:islami/features/time/domain/usecases/get_prayer_header_use_case.dart';
import 'package:islami/features/time/domain/usecases/get_prayer_times_list_use_case.dart';
import 'package:islami/features/time/domain/usecases/schedule_azan_usecase.dart';
import 'package:islami/features/time/presentation/cubit/prayer_times/prayer_times_state.dart';

@injectable
class PrayerTimesCubit extends Cubit<PrayerTimesState> {
  final GetPrayerHeaderUseCase getPrayerHeaderUseCase;
  final GetPrayerTimesListUseCase getPrayerTimesListUseCase;
  final ScheduleAzanUseCase scheduleAzanUseCase;
  final LocationService locationService;

  final AzanAudioController _azanController = AzanAudioController();
  Timer? _autoRefreshTimer;

  double? _lastLat;
  double? _lastLng;
  String? _lastDate;

  bool get isMuted => _azanController.isMuted;

  PrayerTimesCubit({
    required this.getPrayerHeaderUseCase,
    required this.getPrayerTimesListUseCase,
    required this.scheduleAzanUseCase,
    required this.locationService,
  }) : super(PrayerTimesInitial()) {
    _azanController.attachTaskCallback(_onAzanFinishedCallback);
  }

  void _onAzanFinishedCallback() {
    if (isClosed) return;

    final savedState = _azanController.pendingState;
    _azanController.pendingState = null;

    if (savedState != null) {
      emit(savedState);
      return;
    }

    _fetchPrayerTimesInternal(showLoading: false);
  }

  void _startAutoRefreshTimer() {
    _autoRefreshTimer?.cancel();
    _autoRefreshTimer = Timer.periodic(const Duration(seconds: 10), (_) {
      if (!isClosed && state is PrayerTimesLoaded) {
        _fetchPrayerTimesInternal(showLoading: false);
      }
    });
  }

  Map<String, String> _buildTimingsMap(List<PrayerTimeEntity> prayersList) {
    final timings = <String, String>{};
    for (final prayer in prayersList) {
      final key = PrayerTimeFunction.mapPrayerKey(prayer.name);
      if (key != null) {
        timings[key] = prayer.time;
      }
    }
    return timings;
  }

  Future<void> _scheduleBackgroundAzans(
    List<PrayerTimeEntity> prayersList, {
    required DateTime referenceDate,
  }) async {
    try {
      final timings = _buildTimingsMap(prayersList);
      if (timings.isEmpty) return;

      final schedules = PrayerTimeFunction.buildAzanSchedules(
        timings: timings,
        referenceDate: referenceDate,
      );
      await scheduleAzanUseCase(schedules);
    } catch (_) {}
  }

  Future<void> toggleMuteSound() async {
    await _azanController.toggleMute();
    if (!isClosed && state is PrayerTimesLoaded) {
      final currentState = state as PrayerTimesLoaded;
      emit(
        PrayerTimesLoaded(
          headerData: currentState.headerData,
          prayersList: currentState.prayersList,
        ),
      );
    }
  }

  Future<void> fetchPrayerTimes({
    double? latitude,
    double? longitude,
    String? date,
  }) async {
    if (latitude != null) _lastLat = latitude;
    if (longitude != null) _lastLng = longitude;
    if (date != null) _lastDate = date;

    await _fetchPrayerTimesInternal(showLoading: true);
    _startAutoRefreshTimer();
  }

  Future<void> _fetchPrayerTimesInternal({required bool showLoading}) async {
    if (isClosed) return;

    await _azanController.markAzanStarted();

    if (showLoading) {
      emit(PrayerTimesLoading());
    }

    try {
      double finalLat = _lastLat ?? 0.0;
      double finalLng = _lastLng ?? 0.0;

      if (finalLat == 0.0 || finalLng == 0.0) {
        try {
          final coordinates = await locationService.getCurrentCoordinates();
          finalLat = coordinates['latitude'] ?? 30.0444;
          finalLng = coordinates['longitude'] ?? 31.2357;
        } catch (_) {
          finalLat = 30.0444;
          finalLng = 31.2357;
        }
      }

      final finalDate = _lastDate ?? PrayerTimeFunction.formatTodayDate();

      _lastLat = finalLat;
      _lastLng = finalLng;
      _lastDate = finalDate;

      final headerData = await getPrayerHeaderUseCase(
        latitude: finalLat,
        longitude: finalLng,
        date: finalDate,
      );

      final prayersList = await getPrayerTimesListUseCase(
        latitude: finalLat,
        longitude: finalLng,
        date: finalDate,
      );

      if (isClosed) return;

      await _scheduleBackgroundAzans(
        prayersList,
        referenceDate: headerData.gregorianDate,
      );

      final newState = PrayerTimesLoaded(
        headerData: headerData,
        prayersList: prayersList,
      );

      if (_azanController.isAzanPlaying && state is PrayerTimesLoaded) {
        _azanController.pendingState = newState;
        return;
      }

      _azanController.pendingState = null;
      emit(newState);
    } on Failure catch (failure) {
      if (!isClosed && showLoading && !_azanController.isAzanPlaying) {
        emit(PrayerTimesError(message: failure.message));
      }
    } catch (_) {
      if (!isClosed && showLoading && !_azanController.isAzanPlaying) {
        emit(PrayerTimesError(message: AppErrors.unexpectedError));
      }
    }
  }

  @override
  Future<void> close() {
    _autoRefreshTimer?.cancel();
    _azanController.dispose();
    return super.close();
  }
}
