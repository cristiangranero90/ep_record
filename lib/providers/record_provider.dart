import 'package:ep_record/model/record_manager.dart';
import 'package:flutter/foundation.dart';

class RecordProvider with ChangeNotifier {
  final AudioRecorderManager record = AudioRecorderManager();
  bool isRecording = false;

  Future<void> startRecording() async {
    if (!isRecording) {
      isRecording = !isRecording;
      await record.startRecording();
      notifyListeners();
    }
  }

  Future<void> stopRecording() async {
    if (isRecording) {
      isRecording = !isRecording;
      await record.stopRecording();
      notifyListeners();
    }
  }
}
