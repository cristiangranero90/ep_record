import 'package:ep_record/model/record_manager.dart';
import 'package:flutter/foundation.dart';

class RecordProvider with ChangeNotifier {
  final AudioRecorderManager record = AudioRecorderManager();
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
    return record.tempFiles;
  }

  Future<void> stopRecording() async {
    if (isRecording) {
      isRecording = !isRecording;
      record.stopRecording();
      notifyListeners();
    }
  }
}
