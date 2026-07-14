import 'package:ep_record/model/record_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:record/record.dart';

class RecordProvider with ChangeNotifier {
  final AudioRecorderManager record = AudioRecorderManager();
  final ValueNotifier<List<String>> _tempFiles = ValueNotifier<List<String>>(
    [],
  );

  bool isRecording = false;

  //ValueNotifier<double> currentVolume = record.currentVolume;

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
      String? path = await record.stopRecording();
      _tempFiles.value = [..._tempFiles.value, (path ?? "tmp/file/1")];
      notifyListeners();
    }
  }

  String? fileFormat() {
    var aux = record.tempFile();
    return aux?.substring(aux.length - 4).toUpperCase();
  }

  ValueNotifier<List<InputDevice>> devices() {
    return record.getInputList();
  }
}
