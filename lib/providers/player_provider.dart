import 'package:ep_record/model/player_manager.dart';
import 'package:flutter/material.dart';

class PlayerProvider with ChangeNotifier {
  final _audioPlayer = AudioPlayerManager();
  bool isPlaying = false;

  Future<void> playAudio(String path) async {
    if (!isPlaying) {
      isPlaying = true;
      await _audioPlayer.playAudio(path).whenComplete(() {
        isPlaying = false;
      });
    }
    notifyListeners();
  }

  Future<void> stopAudio() async {
    if (isPlaying) {
      await _audioPlayer.stopAudio();
      isPlaying = false;
    }
    notifyListeners();
  }
}
