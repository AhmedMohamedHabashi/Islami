import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:islami/core/errors/app_errors.dart';
import 'package:islami/core/errors/failures.dart';
import 'package:islami/core/services/location_service.dart';
import 'package:islami/core/utils/functions/azan_audio_function.dart';
import 'package:islami/features/time/domain/entities/prayer_time_entity.dart';
import 'package:islami/features/time/domain/usecases/get_prayer_header_use_case.dart';
import 'package:islami/features/time/domain/usecases/get_prayer_times_list_use_case.dart';
import 'package:islami/features/time/presentation/cubit/prayer_times/prayer_times_state.dart';

@injectable
class PrayerTimesCubit extends Cubit<PrayerTimesState> {
  final GetPrayerHeaderUseCase getPrayerHeaderUseCase;
  final GetPrayerTimesListUseCase getPrayerTimesListUseCase;
  final LocationService locationService;
  Timer? _autoRefreshTimer;
  String? _lastNextPrayerTime;

  final AzanAudioFunction _azanAudioFunction = AzanAudioFunction();

  bool get isMuted => _azanAudioFunction.isMuted;

  PrayerTimesCubit({
    required this.getPrayerHeaderUseCase,
    required this.getPrayerTimesListUseCase,
    required this.locationService,
  }) : super(PrayerTimesInitial());

  Future<void> toggleMuteSound() async {
    await _azanAudioFunction.toggleMute();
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

  void _startAutoRefreshTimer(double latitude, double longitude, String date) {
    _autoRefreshTimer?.cancel();
    _autoRefreshTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      if (!isClosed && state is PrayerTimesLoaded) {
        fetchPrayerTimesSilently(
          latitude: latitude,
          longitude: longitude,
          date: date,
        );
      }
    });
  }

  String? _resolveAdhanPrayerName({
    required List<PrayerTimeEntity> prayersList,
    required String previousNextPrayerTime,
    required String currentNextPrayerTime,
  }) {
    for (final prayer in prayersList) {
      if (prayer.time.trim() == previousNextPrayerTime.trim()) {
        return prayer.name;
      }
    }

    for (final prayer in prayersList) {
      if (prayer.isNext || prayer.time.trim() == currentNextPrayerTime.trim()) {
        return prayer.name;
      }
    }

    return null;
  }

  Future<void> fetchPrayerTimesSilently({
    required double latitude,
    required double longitude,
    String? date,
  }) async {
    try {
      final finalDate = date ?? _getTodayFormattedDate();

      final headerData = await getPrayerHeaderUseCase(
        latitude: latitude,
        longitude: longitude,
        date: finalDate,
      );

      final prayersList = await getPrayerTimesListUseCase(
        latitude: latitude,
        longitude: longitude,
        date: finalDate,
      );

      if (isClosed) return;

      final String currentNextPrayerTime = headerData.nextPrayTime;

      if (_lastNextPrayerTime != null &&
          _lastNextPrayerTime != currentNextPrayerTime) {
        final String? adhanPrayerName = _resolveAdhanPrayerName(
          prayersList: prayersList,
          previousNextPrayerTime: _lastNextPrayerTime!,
          currentNextPrayerTime: currentNextPrayerTime,
        );

        _azanAudioFunction.playAzan(() {
          if (!isClosed && state is PrayerTimesLoaded) {
            final currentState = state as PrayerTimesLoaded;
            final stateToEmit = _azanAudioFunction.pendingState ?? currentState;
            _azanAudioFunction.pendingState = null;
            emit(
              PrayerTimesLoaded(
                headerData: stateToEmit.headerData,
                prayersList: stateToEmit.prayersList,
              ),
            );
          }
        }, prayerName: adhanPrayerName);
      }

      _lastNextPrayerTime = currentNextPrayerTime;

      final newState = PrayerTimesLoaded(
        headerData: headerData,
        prayersList: prayersList,
      );

      if (_azanAudioFunction.isAzanPlaying) {
        _azanAudioFunction.pendingState = newState;
        return;
      }

      emit(newState);
    } on Failure catch (_) {
    } catch (_) {}
  }

  Future<void> fetchPrayerTimes({
    double? latitude,
    double? longitude,
    String? date,
  }) async {
    if (isClosed) return;

    emit(PrayerTimesLoading());

    try {
      double finalLat = latitude ?? 0.0;
      double finalLng = longitude ?? 0.0;

      if (finalLat == 0.0 || finalLng == 0.0) {
        final Map<String, double> coordinates = await locationService
            .getCurrentCoordinates();
        finalLat = coordinates['latitude'] ?? 30.0444;
        finalLng = coordinates['longitude'] ?? 31.2357;
      }

      final finalDate = date ?? _getTodayFormattedDate();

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

      _lastNextPrayerTime = headerData.nextPrayTime;

      emit(PrayerTimesLoaded(headerData: headerData, prayersList: prayersList));

      _startAutoRefreshTimer(finalLat, finalLng, finalDate);
    } on Failure catch (failure) {
      if (!isClosed) {
        emit(PrayerTimesError(message: failure.message));
      }
    } catch (_) {
      if (!isClosed) {
        emit(PrayerTimesError(message: AppErrors.unexpectedError));
      }
    }
  }

  String _getTodayFormattedDate() {
    final now = DateTime.now();
    String day = now.day.toString().padLeft(2, '0');
    String month = now.month.toString().padLeft(2, '0');
    String year = now.year.toString();

    return '$day-$month-$year';
  }

  @override
  Future<void> close() {
    _autoRefreshTimer?.cancel();
    _azanAudioFunction.dispose();
    return super.close();
  }
}
