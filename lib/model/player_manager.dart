import 'package:audioplayers/audioplayers.dart';

class AudioPlayerManager {
  final _audioPlayer = AudioPlayer();
  bool _isPlaying = false;

  Future<void> playAudio(String path) async {
    if (!_isPlaying) {
      _isPlaying = true;
      try {
        //await _audioPlayer.setSourceDeviceFile(path);
        await _audioPlayer.play(DeviceFileSource(path)).whenComplete(() {
          _isPlaying = false;
        });
      } catch (e) {
        _isPlaying = false;
      }
    }
  }

  bool isPlaying() {
    return _isPlaying;
  }

  Future<void> stopAudio() async {
    try {
      await _audioPlayer.stop();
      _isPlaying = false;
    } catch (e) {
      _isPlaying = false;
    }
  }
}
