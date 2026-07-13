import 'package:ep_record/model/record_manager.dart';
import 'package:flutter/foundation.dart';

class RecordProvider with ChangeNotifier {
  final AudioRecorderManager record = AudioRecorderManager();
  ValueNotifier<List<String>> tempFiles = ValueNotifier<List<String>>([]);
  ValueNotifier<List<String>> inputList = ValueNotifier<List<String>>([]);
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
    return tempFiles;
  }

  Future<void> stopRecording() async {
    if (isRecording) {
      isRecording = !isRecording;
      String? path = await record.stopRecording();
      tempFiles.value = [...tempFiles.value, (path ?? "tmp/file/1")];
      notifyListeners();
    }
  }
}
