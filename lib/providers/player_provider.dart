import 'package:ep_record/model/player_manager.dart';
import 'package:material_ui/material_ui.dart';

class PlayerProvider with ChangeNotifier {
  final _audioPlayer = AudioPlayerManager();
  late var isPlaying = _audioPlayer.isPlaying();

  Future<void> playAudio(String path) async {
    await _audioPlayer.playAudio(path);
    isPlaying = getPlay();
    notifyListeners();
  }

  Future<void> stopAudio() async {
    await _audioPlayer.stopAudio();
    isPlaying = getPlay();
    notifyListeners();
  }

  String? getId() => _audioPlayer.getPlayerID();

  bool getPlay() {
    notifyListeners();
    return _audioPlayer.isPlaying();
  }
}
