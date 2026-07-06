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

  Future<double> currentVolume() async {
    notifyListeners();
    return record.currentVolume.value;
  }

  Future<void> stopRecording() async {
    if (isRecording) {
      isRecording = !isRecording;
      await record.stopRecording();
      notifyListeners();
    }
  }
}
