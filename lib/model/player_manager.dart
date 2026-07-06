import 'package:audioplayers/audioplayers.dart';

class AudioPlayerManager {
  final audioPlayer = AudioPlayer();
  bool isPlaying = false;

  Future<void> playAudio(String path) async {
    try {
      isPlaying = true;
      await audioPlayer.setSourceDeviceFile(path);
      await audioPlayer.resume();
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
