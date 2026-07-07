import 'package:just_audio/just_audio.dart';

class AudioPlayerManager {
  final audioPlayer = AudioPlayer();
  bool isPlaying = false;

  Future<void> playAudio(String path) async {
    try {
      isPlaying = true;
      await audioPlayer.setFilePath(path);
      await audioPlayer.play();
    } catch (e) {
      print(e);
      isPlaying = false;
    }
  }

  Future<void> stopAudio() async {
    try {
      await audioPlayer.stop();
      await audioPlayer.dispose();
    } catch (e) {
      print(e);
      await audioPlayer.dispose();
      isPlaying = false;
    }
  }
}
