import 'package:islami/features/radio/domain/entities/reciter_entities.dart';

import '../../domain/entities/radio_station_entity.dart';

enum LoadStatus { initial, loading, success, failure }

class RadioState {
  final int selectedTabIndex;
  final String? playingKey;
  final bool isPlaying;
  final Set<String> mutedKeys;
  final String? playbackError;

  final LoadStatus recitersStatus;
  final List<ReciterEntity> reciters;
  final String? recitersError;

  final LoadStatus radiosStatus;
  final List<RadioStationEntity> radios;
  final String? radiosError;

  const RadioState({
    this.selectedTabIndex = 0,
    this.playingKey,
    this.isPlaying = false,
    this.mutedKeys = const {},
    this.playbackError,
    this.recitersStatus = LoadStatus.initial,
    this.reciters = const [],
    this.recitersError,
    this.radiosStatus = LoadStatus.initial,
    this.radios = const [],
    this.radiosError,
  });

  RadioState copyWith({
    int? selectedTabIndex,
    String? playingKey,
    bool? isPlaying,
    bool clearPlaying = false,
    Set<String>? mutedKeys,
    String? playbackError,
    bool clearPlaybackError = false,
    LoadStatus? recitersStatus,
    List<ReciterEntity>? reciters,
    String? recitersError,
    LoadStatus? radiosStatus,
    List<RadioStationEntity>? radios,
    String? radiosError,
  }) {
    return RadioState(
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      playingKey: clearPlaying ? null : (playingKey ?? this.playingKey),
      isPlaying: clearPlaying ? false : (isPlaying ?? this.isPlaying),
      mutedKeys: mutedKeys ?? this.mutedKeys,
      playbackError: clearPlaybackError
          ? null
          : (playbackError ?? this.playbackError),
      recitersStatus: recitersStatus ?? this.recitersStatus,
      reciters: reciters ?? this.reciters,
      recitersError: recitersError ?? this.recitersError,
      radiosStatus: radiosStatus ?? this.radiosStatus,
      radios: radios ?? this.radios,
      radiosError: radiosError ?? this.radiosError,
    );
  }
}
