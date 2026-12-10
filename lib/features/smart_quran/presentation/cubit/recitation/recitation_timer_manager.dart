import 'dart:async';

class RecitationTimerManager {
  final Stopwatch _stopwatch = Stopwatch();

  Timer? _durationTimer;
  Timer? _wordHighlightTimer;

  int _currentWordIndex = -1;

  Duration get elapsed => _stopwatch.elapsed;

  int get currentWordIndex => _currentWordIndex;

  void startDurationTimer({required void Function(Duration duration) onTick}) {
    _stopwatch.start();

    _durationTimer?.cancel();

    _durationTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => onTick(_stopwatch.elapsed),
    );
  }

  void pauseDurationTimer() {
    _stopwatch.stop();

    _durationTimer?.cancel();
    _durationTimer = null;
  }

  void resetDuration() {
    _durationTimer?.cancel();
    _durationTimer = null;

    _stopwatch
      ..stop()
      ..reset();
  }

  void startWordHighlightTimer({
    required int totalWordCount,
    required void Function(int wordIndex) onWordChanged,
  }) {
    _wordHighlightTimer?.cancel();

    _currentWordIndex = -1;

    if (totalWordCount <= 0) return;

    _wordHighlightTimer = Timer.periodic(const Duration(milliseconds: 800), (
      timer,
    ) {
      if (_currentWordIndex >= totalWordCount - 1) {
        timer.cancel();
        _wordHighlightTimer = null;
        return;
      }

      _currentWordIndex++;
      onWordChanged(_currentWordIndex);
    });
  }

  void stopWordHighlightTimer() {
    _wordHighlightTimer?.cancel();
    _wordHighlightTimer = null;
  }

  void resetWordHighlight() {
    stopWordHighlightTimer();
    _currentWordIndex = -1;
  }

  void dispose() {
    _durationTimer?.cancel();
    _wordHighlightTimer?.cancel();

    _durationTimer = null;
    _wordHighlightTimer = null;

    resetDuration();
    resetWordHighlight();
  }
}
