import 'package:audioplayers/audioplayers.dart';

class RecitationAudioManager {
  final AudioPlayer _audioPlayer = AudioPlayer();

  bool _isPlaying = false;
  int _playbackRequestId = 0;

  bool get isPlaying => _isPlaying;

  Future<void> toggle({
    required Future<List<String>> Function() getAudioUrls,
  }) async {
    if (_isPlaying) {
      await stop();
      return;
    }

    final requestId = ++_playbackRequestId;
    _isPlaying = true;

    try {
      final audioUrls = await getAudioUrls();

      if (requestId != _playbackRequestId) return;

      for (final url in audioUrls) {
        if (requestId != _playbackRequestId) break;

        final playbackFinished = _audioPlayer.onPlayerComplete.first;

        await _audioPlayer.play(UrlSource(url));

        await playbackFinished;
      }
    } catch (_) {
      if (requestId == _playbackRequestId) {
        await _audioPlayer.stop();
      }
    } finally {
      if (requestId == _playbackRequestId) {
        _isPlaying = false;
      }
    }
  }

  Future<void> stop() async {
    _playbackRequestId++;
    _isPlaying = false;

    await _audioPlayer.stop();
  }

  Future<void> dispose() async {
    await stop();
    await _audioPlayer.dispose();
  }
}
