import 'package:speech_to_text/speech_to_text.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

import '../ai/threat_analyzer.dart';

class AiDetectionService {
  final SpeechToText _speech = SpeechToText();
  Interpreter? _interpreter;

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = await _speech.initialize();
    try {
      _interpreter = await Interpreter.fromAsset('threat_model.tflite');
    } catch (_) {
      _interpreter = null;
    }
  }

  Future<void> startListening(void Function(String text, double score) onResult) async {
    await initialize();
    if (!_initialized) return;

    await _speech.listen(
      listenMode: ListenMode.confirmation,
      partialResults: true,
      onResult: (result) {
        final text = result.recognizedWords.trim();
        if (text.isEmpty) return;
        final lexical = ThreatAnalyzer.analyze(text);
        final score = _mergeModelScore(lexical);
        onResult(text, score);
      },
    );
  }

  Future<void> stopListening() async {
    await _speech.stop();
  }

  double _mergeModelScore(double lexical) {
    if (_interpreter == null) return lexical;
    return lexical.clamp(0, 1);
  }
}
