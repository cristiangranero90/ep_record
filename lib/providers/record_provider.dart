import 'package:ep_record/model/record_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:record/record.dart';

class RecordProvider with ChangeNotifier {
  final AudioRecorderManager record = AudioRecorderManager();
  final ValueNotifier<List<String>> _tempFiles = ValueNotifier<List<String>>(
    [],
  );
  ValueNotifier<InputDevice?> selectedInput = ValueNotifier<InputDevice?>(null);
  List<InputDevice>? inputDevices = [];
  bool isRecording = false;
  bool isPaused = false;

  RecordProvider() {
    loadDevices();
  }

  Future<void> loadDevices() async {
    await record.refreshDevices();
    selectedInput.value = record.getSelected().value;
    inputDevices = devices().value;
    notifyListeners();
  }

  Future<void> startRecording() async {
    if (!isRecording) {
      isRecording = !isRecording;

      await record.startRecording();
      //currentVolume = record.currentVolume;
      notifyListeners();
    }
  }

  ValueNotifier<List<double>> wavePoints() {
    //notifyListeners();
    return record.wavePointsNotifier;
  }

  ValueNotifier<List<String>> audioFiles() {
    //notifyListeners();
    return _tempFiles;
  }

  Future<void> stopRecording() async {
    if (isRecording) {
      isRecording = !isRecording;
      isPaused = false;
      String? path = await record.stopRecording();
      _tempFiles.value = [..._tempFiles.value, (path ?? "tmp/file/1")];
      notifyListeners();
    }
  }

  Future<void> pause() async {
    if (isRecording) {
      if (!isPaused) {
        isPaused = !isPaused;
        await record.pauseRecording();
      } else {
        await record.resumeRecording();
        isPaused = !isPaused;
      }
    }
    notifyListeners();
  }

  String? fileFormat() {
    var aux = record.tempFile();
    return aux?.substring(aux.length - 4).toUpperCase();
  }

  ValueNotifier<List<InputDevice>> devices() {
    return record.getInputList();
  }

  void setDevice(InputDevice device) {
    //record.setDevice(device);
    selectedInput.value = device;
    //getDevice();
    notifyListeners();
  }

  void getDevice() {
    selectedInput.value = record.getSelected().value;
    notifyListeners();
  }
}
