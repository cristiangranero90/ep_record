import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'package:record/record.dart';

class AudioRecorderManager {
  // 1. Initialize the recorder instance
  final AudioRecorder _audioRecorder = AudioRecorder();

  List<AudioEncoder> encoderOptions = [
    AudioEncoder.aacLc,
    AudioEncoder.wav,
    AudioEncoder.flac,
  ]; // Default encoder
  String? _tempFilePath; // Temporary file path for recording
  StreamSubscription<Amplitude>? _amplitudeSubscription;
  ValueNotifier<double> currentVolume = ValueNotifier<double>(
    0.0,
  ); // Usa esto para mover tu animación

  final ValueNotifier<List<double>> wavePointsNotifier =
      ValueNotifier<List<double>>([]);
  final List<double> _localPoints = [];
  final int maxPoints = 40; // Número de barras visibles en pantalla
  bool _isStopping = false;

  // 2. Start recording to a local file path
  Future<void> startRecording() async {
    try {
      // Always verify user permissions first
      if (await _audioRecorder.hasPermission()) {
        _localPoints.clear();
        wavePointsNotifier.value = [];
        // Define audio configurations (defaults to m4a/aac)
        final tempDir = await getTemporaryDirectory();
        const recordConfig = RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: 44100,
          numChannels: 2,
        );
        // Start capturing audio to the designated path
        final fileName =
            'temp_audio_${DateTime.now().millisecondsSinceEpoch}.pcm';
        _tempFilePath = p.join(tempDir.path, fileName);

        await _audioRecorder.start(recordConfig, path: _tempFilePath!);
        _amplitudeSubscription = _audioRecorder
            .onAmplitudeChanged(
              const Duration(milliseconds: 50),
            ) // Actualiza cada 50ms
            .listen((amplitude) {
              if (_isStopping) return;
              // amplitude.current va de -160dB (silencio) a 0dB (máximo volumen)
              // Lo normalizamos a un rango de 0.0 a 1.0 para los widgets de Flutter:
              double value = (amplitude.current + 160) / 160;
              currentVolume.value = value.clamp(0.0, 1.0);

              if (_localPoints.length >= maxPoints) {
                _localPoints.removeAt(0); // Eliminamos el punto más viejo
              }
              _localPoints.add(
                currentVolume.value,
              ); // Agregamos el volumen real actual

              // Notificamos solo a la UI del dibujo

              wavePointsNotifier.value = List.from(_localPoints);
            });
      }
    } catch (e) {
      print('Error starting record: $e');
    }
  }

  // 3. Stop recording and retrieve the file path
  Future<String?> stopRecording() async {
    if (_isStopping) return null;
    _isStopping = true;

    try {
      var path = await _audioRecorder.stop();
      await Future.delayed(const Duration(milliseconds: 200));

      if (_amplitudeSubscription != null) {
        await _amplitudeSubscription!.cancel();
        _amplitudeSubscription = null;
      }
      await Future.microtask(() {});

      //await _audioRecorder.dispose();
      //_audioRecorder = AudioRecorder();

      wavePointsNotifier.value = [];
      return path;
      // Returns the exact path to the saved file
    } catch (e) {
      print('Error stopping record: $e');
      wavePointsNotifier.value = [];

      if (_amplitudeSubscription != null) {
        await _amplitudeSubscription!.cancel();
        _amplitudeSubscription = null;
      }

      //await _audioRecorder.dispose();
      //_audioRecorder = AudioRecorder();

      return null;
    } finally {
      _isStopping = false;
    }
  }

  //Future<double> getVolume() async => currentVolume.value;

  // 4. Pause and resume controls
  Future<void> pauseRecording() async => await _audioRecorder.pause();
  Future<void> resumeRecording() async => await _audioRecorder.resume();

  // 5. Clean up memory allocations when done
  void dispose() {
    _audioRecorder.dispose();
  }
}
