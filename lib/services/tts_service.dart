import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TtsService {
  final FlutterTts _flutterTts = FlutterTts();

  Future<void> speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setPitch(1.0);
    await _flutterTts.speak(text);
  }

  Future<void> stop() async {
    await _flutterTts.stop();
  }
  
  Future<void> setCompletionHandler(Function() handler) async {
    _flutterTts.setCompletionHandler(handler);
  }
}

final ttsServiceProvider = Provider<TtsService>((ref) {
  return TtsService();
});
