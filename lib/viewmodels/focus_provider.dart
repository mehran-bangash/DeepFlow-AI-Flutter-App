
import 'package:flutter_riverpod/legacy.dart';
import '../services/tf_lite_service.dart';


class FocusState {
  final double score;        // Aggregated session score
  final List<double> rhythmData; // Real-time graph data
  final String status;

  FocusState({
    required this.score,
    required this.rhythmData,
    required this.status,
  });
}

class FocusNotifier extends StateNotifier<FocusState> {
  final TFLiteService _ai = TFLiteService();
  double _lastOffset = 0.0;
  double _totalScrollDistance = 0.0;

  // Buffers
  final List<double> _sessionBuffer = [];
  static const double _updateThreshold = 2250.0; // 450px height * 5 images

  FocusNotifier() : super(
    FocusState(
      score: 1.0,
      rhythmData: List.generate(20, (_) => 0.0),
      status: "ANALYZING...",
    ),
  ) {
    _ai.loadModel();
  }

  void updateScroll(double currentOffset) {
    double diff = (currentOffset - _lastOffset).abs();
    _lastOffset = currentOffset;
    _totalScrollDistance += diff;

    // 1. Calculate Real-time Physics for the Graph
    double instantVelocity = (diff / 25.0).clamp(0.0, 1.0);
    List<double> currentRhythm = List.from(state.rhythmData)
      ..removeAt(0)
      ..add(instantVelocity);

    // 2. Get Raw AI Prediction in background
    double rawAiScore = _ai.predictFocus(currentRhythm);
    _sessionBuffer.add(rawAiScore);

    // 3. Trigger UI Update only after ~5 images (2250px)
    if (_totalScrollDistance >= _updateThreshold) {
      // Calculate average of the last session
      double averageScore = _sessionBuffer.reduce((a, b) => a + b) / _sessionBuffer.length;

      state = FocusState(
        score: averageScore,
        rhythmData: currentRhythm,
        status: averageScore > 0.5 ? "FOCUSED" : "DISTRACTED",
      );

      // Reset session tracking
      _totalScrollDistance = 0;
      _sessionBuffer.clear();
    } else {
      // Just update the graph (rhythmData) without jumping the score/status
      state = FocusState(
        score: state.score,
        rhythmData: currentRhythm,
        status: state.status,
      );
    }
  }

  void runStressTest(bool focus) {
    double score = focus ? 0.95 : 0.05;
    state = FocusState(
      score: score,
      rhythmData: List.generate(20, (_) => focus ? 0.1 : 0.9),
      status: focus ? "FOCUSED" : "DISTRACTED",
    );
  }
}

final focusProvider = StateNotifierProvider<FocusNotifier, FocusState>(
      (ref) => FocusNotifier(),
);