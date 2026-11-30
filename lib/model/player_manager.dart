import 'package:audioplayers/audioplayers.dart';

class AudioPlayerManager {
  final _audioPlayer = AudioPlayer();
  bool _isPlaying = false;
  bool _isPaused = false;
  Duration? _actualDuration;

  Future<void> playAudio(String path) async {
    if (!_isPlaying && path.isNotEmpty) {
      try {
        _isPlaying = true;
        // Save the source, in general is a TMP file/directory
        await _audioPlayer.setSourceDeviceFile(path);
        //When the source is setted in other instance, resume is used
        await _audioPlayer.resume();
        await Future.delayed(Duration(seconds: 2));
        getPlayerID();
        _isPlaying = false;
      } catch (e) {
        _isPlaying = false;
      }
    }
  }

  Future<Duration?> getDuration() async {
    try {
      _actualDuration = await _audioPlayer.getDuration();
      return _actualDuration;
    } catch (e) {
      return null;
    }
  }

  String? getPlayerID() {
    print("Spurce is: ${_audioPlayer.playerId}");
    return _audioPlayer.source.toString();
  }

  bool isPlaying() {
    return _audioPlayer.getCurrentPosition() == _audioPlayer.getDuration();
  }

  Future<void> pauseAudio() async {
    if (!_isPaused && _isPlaying) {
      await _audioPlayer.pause();

      _isPaused = true;
    }
  }

  Future<void> resumeAudio() async {
    if (_isPaused) {
      await _audioPlayer.resume();
      _isPaused = false;
    }
  }

  Future<void> stopAudio() async {
    try {
      await _audioPlayer.stop();
      _isPlaying = false;
      _isPaused = false;
    } catch (e) {
      _isPlaying = false;
    }
  }
}
