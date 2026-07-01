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

  // 2. Start recording to a local file path
  Future<void> startRecording() async {
    try {
      // Always verify user permissions first
      if (await _audioRecorder.hasPermission()) {
        // Define audio configurations (defaults to m4a/aac)
        final _tempDir = await getTemporaryDirectory();
        const recordConfig = RecordConfig(
          encoder: AudioEncoder.aacLc,
          sampleRate: 44100,
          bitRate: 128000,
        );

        // Start capturing audio to the designated path
        final fileName =
            'temp_audio_${DateTime.now().millisecondsSinceEpoch}.m4a';
        _tempFilePath = p.join(_tempDir.path, fileName);

        await _audioRecorder.start(recordConfig, path: _tempFilePath!);
      }
    } catch (e) {
      print('Error starting record: $e');
    }
  }

  // 3. Stop recording and retrieve the file path
  Future<String?> stopRecording() async {
    try {
      final path = await _audioRecorder.stop();

      return path; // Returns the exact path to the saved file
    } catch (e) {
      print('Error stopping record: $e');
      return null;
    }
  }

  // 4. Pause and resume controls
  Future<void> pauseRecording() async => await _audioRecorder.pause();
  Future<void> resumeRecording() async => await _audioRecorder.resume();

  // 5. Clean up memory allocations when done
  void dispose() {
    _audioRecorder.dispose();
  }
}
