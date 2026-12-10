import 'dart:typed_data';

import 'package:islami/core/utils/helpers/wav_audio_encoder.dart';

class RecitationProcessor {
  Uint8List encodeAudio(List<Uint8List> audioChunks) {
    if (audioChunks.isEmpty) {
      throw ArgumentError('No recorded audio chunks available.');
    }

    final audioBytes = WavAudioEncoder.encodePcm16Mono(chunks: audioChunks);

    if (audioBytes.length <= 44) {
      throw StateError('Recorded audio is empty or invalid.');
    }

    return audioBytes;
  }
}
