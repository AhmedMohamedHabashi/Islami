import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:islami/features/time/presentation/cubit/prayer_times/prayer_times_state.dart';

class AzanAudioFunction {
  bool isMuted = false;
  bool _isAzanPlaying = false;
  final AudioPlayer _audioPlayer = AudioPlayer();
  StreamSubscription<void>? _completeSubscription;
  PrayerTimesLoaded? pendingState;

  bool get isAzanPlaying => _isAzanPlaying;

  Future<void> toggleMute() async {
    isMuted = !isMuted;
    if (isMuted) {
      await _audioPlayer.setVolume(0.0);
    } else {
      await _audioPlayer.setVolume(1.0);
    }
  }

  String _resolveAzanAsset(String? prayerName) {
    final normalized = (prayerName ?? '').trim().toLowerCase();
    final isFajr = normalized == 'fajr' || normalized == 'الفجر';
    return isFajr ? 'audio/azan_fajr.mp3' : 'audio/azan_regular.mp3';
  }

  Future<void> playAzan(
    VoidCallback onAzanFinished, {
    String? prayerName,
  }) async {
    if (_isAzanPlaying) return;

    try {
      _isAzanPlaying = true;
      await _completeSubscription?.cancel();
      await _audioPlayer.stop();

      await _audioPlayer.setVolume(1.0);
      isMuted = false;

      _completeSubscription = _audioPlayer.onPlayerComplete.listen((_) async {
        await _completeSubscription?.cancel();
        _completeSubscription = null;
        if (!_isAzanPlaying) return;

        _isAzanPlaying = false;
        onAzanFinished();
        pendingState = null;
      });

      final assetPath = _resolveAzanAsset(prayerName);
      await _audioPlayer.play(AssetSource(assetPath));
    } catch (e) {
      await _completeSubscription?.cancel();
      _completeSubscription = null;
      _isAzanPlaying = false;
      debugPrint('خطأ في تشغيل صوت الأذان: $e');
    }
  }

  void dispose() {
    _completeSubscription?.cancel();
    _audioPlayer.dispose();
  }
}
