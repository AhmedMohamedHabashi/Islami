import 'dart:typed_data';

class WavAudioEncoder {
  WavAudioEncoder._();

  static Uint8List encodePcm16Mono({
    required List<Uint8List> chunks,
    int sampleRate = 16000,
  }) {
    final audioBuilder = BytesBuilder(copy: false);

    for (final chunk in chunks) {
      audioBuilder.add(chunk);
    }

    var pcmData = audioBuilder.takeBytes();

    // PCM16 requires an even number of bytes.
    if (pcmData.length.isOdd) {
      pcmData = Uint8List.fromList(pcmData.sublist(0, pcmData.length - 1));
    }

    const channels = 1;
    const bitsPerSample = 16;

    final byteRate = sampleRate * channels * bitsPerSample ~/ 8;
    final blockAlign = channels * bitsPerSample ~/ 8;

    final header = ByteData(44);

    void writeString(int offset, String value) {
      for (var i = 0; i < value.length; i++) {
        header.setUint8(offset + i, value.codeUnitAt(i));
      }
    }

    writeString(0, 'RIFF');
    header.setUint32(4, 36 + pcmData.length, Endian.little);
    writeString(8, 'WAVE');
    writeString(12, 'fmt ');
    header.setUint32(16, 16, Endian.little);
    header.setUint16(20, 1, Endian.little);
    header.setUint16(22, channels, Endian.little);
    header.setUint32(24, sampleRate, Endian.little);
    header.setUint32(28, byteRate, Endian.little);
    header.setUint16(32, blockAlign, Endian.little);
    header.setUint16(34, bitsPerSample, Endian.little);
    writeString(36, 'data');
    header.setUint32(40, pcmData.length, Endian.little);

    final result = BytesBuilder(copy: false)
      ..add(header.buffer.asUint8List())
      ..add(pcmData);

    return result.takeBytes();
  }
}
