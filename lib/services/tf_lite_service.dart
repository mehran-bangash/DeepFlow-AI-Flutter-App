import 'package:tflite_flutter/tflite_flutter.dart';
import 'dart:typed_data';

class TFLiteService {
  Interpreter? _interpreter;
  bool isModelLoaded = false;

  Future<void> loadModel() async {
    try {
      // Configuration for the neural engine
      var options = InterpreterOptions()..threads = 2;

      _interpreter = await Interpreter.fromAsset(
          'assets/pulse_model.tflite',
          options: options
      );

      isModelLoaded = true;
      print('✅ PHYSICAL AI LOADED SUCCESSFULLY');
    } catch (e) {
      print('❌ LOAD ERROR: $e');
      print('💡 Note: Ensure your build.gradle includes tflite-select if using Flex ops.');
    }
  }

  double predictFocus(List<double> scrollData) {
    if (!isModelLoaded || scrollData.length < 20) return 0.5;

    try {
      // Standardize input to Float32List
      final input = Float32List.fromList(scrollData.take(20).toList());
      var inputBuffer = input.reshape([1, 20, 1]);

      // Prepare output buffer [1, 1] for the sigmoid result
      var outputBuffer = List<double>.filled(1, 0).reshape([1, 1]);

      _interpreter!.run(inputBuffer, outputBuffer);

      double score = outputBuffer[0][0];

      // DIAGNOSTIC LOG: Vital for checking the model's physical sensitivity
      print("RAW_AI_SCORE: $score | STATE: ${score > 0.5 ? 'FOCUSED' : 'DISTRACTED'}");

      return score;
    } catch (e) {
      print('❌ AI EXECUTION ERROR: $e');
      return 0.5;
    }
  }

  void dispose() {
    _interpreter?.close();
  }
}