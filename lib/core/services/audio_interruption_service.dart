import 'dart:async';

import 'package:injectable/injectable.dart';

@lazySingleton
class AudioInterruptionService {
  static const Duration _maxInterruption = Duration(minutes: 10);

  int _count = 0;
  Timer? _watchdog;
  final StreamController<bool> _controller = StreamController<bool>.broadcast();

  Stream<bool> get stream => _controller.stream;

  bool get isInterrupted => _count > 0;

  void begin() {
    _count++;
    if (_count == 1) {
      _controller.add(true);
      _watchdog = Timer(_maxInterruption, _reset);
    }
  }

  void end() {
    if (_count == 0) return;
    _count--;
    if (_count == 0) _finish();
  }

  void _reset() {
    if (_count == 0) return;
    _count = 0;
    _finish();
  }

  void _finish() {
    _watchdog?.cancel();
    _watchdog = null;
    _controller.add(false);
  }
}
