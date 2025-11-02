import 'package:audioplayers/audioplayers.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isPlaying = false;

  bool get isPlaying => _isPlaying;

  Future<void> playAudio(String assetPath) async {
    try {
      // Stop any currently playing audio
      await stop();

      _isPlaying = true;

      // In a real app, you would use:
      // await _audioPlayer.play(AssetSource(assetPath));

      // For prototype, we'll simulate playback
      await Future.delayed(const Duration(seconds: 1));
      _isPlaying = false;
    } catch (e) {
      print('Error playing audio: $e');
      _isPlaying = false;
    }
  }

  Future<void> stop() async {
    await _audioPlayer.stop();
    _isPlaying = false;
  }

  Future<void> pause() async {
    await _audioPlayer.pause();
    _isPlaying = false;
  }

  Future<void> resume() async {
    await _audioPlayer.resume();
    _isPlaying = true;
  }

  void dispose() {
    _audioPlayer.dispose();
  }
}
