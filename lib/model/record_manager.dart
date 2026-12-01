import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:record/record.dart';

class AudioRecorderManager {
  //Tempory file path
  String? _tempFilePath;
  //Data for main painter animation
  StreamSubscription<Amplitude>? _amplitudeSubscription;
  ValueNotifier<double> currentVolume = ValueNotifier<double>(0.0);
  //Flag
  bool _isStopping = false;
  //Instance of AudioRecord
  late final AudioRecorder _audioRecorder = AudioRecorder();
  final ValueNotifier<List<InputDevice>> _inputList =
      ValueNotifier<List<InputDevice>>([]);
  List<AudioEncoder> encoderOptions = [
    AudioEncoder.aacLc,
    AudioEncoder.wav,
    AudioEncoder.flac,
  ];
  final ValueNotifier<List<double>> wavePointsNotifier =
      ValueNotifier<List<double>>([]);
  final List<double> _localPoints = [];
  final int maxPoints = 40;
  final log = Logger("AudioRecorder");
  final ValueNotifier<InputDevice?> _selectedDevice =
      ValueNotifier<InputDevice?>(null);

  AudioRecorderManager() {
    refreshDevices();
  }

  Future<void> refreshDevices() async {
    final list = await _audioRecorder.listInputDevices();
    _inputList.value = list;
    _selectedDevice.value ??= list.firstOrNull;
  }

  ValueNotifier<List<InputDevice>> getInputList() {
    return _inputList;
  }

  String? tempFile() {
    return _tempFilePath;
  }

  ValueNotifier<InputDevice?> getSelected() {
    return _selectedDevice;
  }

  void setDevice(InputDevice device) {
    if (_inputList.value.contains(device)) {
      _selectedDevice.value = device;
    } else {
      log.shout("The device selected, do not exist ${device.toString()}");
    }
  }

  Future<void> startRecording() async {
    try {
      // Permission verification TODO: If not, shown a modal
      if (await _audioRecorder.hasPermission()) {
        _localPoints.clear();
        wavePointsNotifier.value = [];
        // Temp path & recording config
        final tempDir = await getTemporaryDirectory();
        const recordConfig = RecordConfig(
          encoder: AudioEncoder.wav,
          sampleRate: 44100,
          numChannels: 2,
        );
        // Start capturing audio to the designated path
        final fileName =
            'temp_audio_${DateTime.now().millisecondsSinceEpoch}.wav';
        _tempFilePath = p.join(tempDir.path, fileName);

        await _audioRecorder.start(recordConfig, path: _tempFilePath!);
        _amplitudeSubscription = _audioRecorder
            .onAmplitudeChanged(const Duration(milliseconds: 50))
            .listen((amplitude) {
              if (_isStopping) return;

              double value = (amplitude.current + 160) / 160;
              currentVolume.value = value.clamp(0.0, 1.0);

              if (_localPoints.length >= maxPoints) {
                _localPoints.removeAt(0);
              }
              _localPoints.add(currentVolume.value);
              wavePointsNotifier.value = List.from(_localPoints);
            });
      }
    } catch (e) {
      log.shout(e);
    }
  }

  Future<String?> stopRecording() async {
    if (_isStopping) return null;
    _isStopping = true;

    try {
      if (_amplitudeSubscription != null) {
        await _amplitudeSubscription?.cancel();
        _amplitudeSubscription = null;
      }

      var path = await _audioRecorder.stop();
      //await _audioRecorder.cancel();
      await Future.delayed(const Duration(milliseconds: 200));
      //await _audioRecorder.dispose();

      wavePointsNotifier.value = [];
      return path;
      // Returns the exact path to the saved file
    } catch (e) {
      wavePointsNotifier.value = [];

      if (_amplitudeSubscription != null) {
        await _amplitudeSubscription!.cancel();
        _amplitudeSubscription = null;
      }
      //_audioRecorder.dispose();

      return ("ERROR");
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
