import 'package:ep_record/model/player_manager.dart';
import 'package:flutter/material.dart';

class PlayerProvider with ChangeNotifier {
  final _audioPlayer = AudioPlayerManager();
  //late var isPlaying = _audioPlayer.isPlaying();

  Future<void> playAudio(String path) async {
    await _audioPlayer.playAudio(path);
    notifyListeners();
  }

  Future<void> stopAudio() async {
    await _audioPlayer.stopAudio();
    notifyListeners();
  }

  bool isPlaying() => _audioPlayer.isPlaying();
}
