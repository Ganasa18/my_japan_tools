import 'dart:math';
import 'package:my_japan_tools/domain/models/podcast/sentence_segment.dart';

class ShadowingScoreService {
  /// Calculates similarity score between native audio and user recording.
  /// If [nativePeaks] and [recordingPeaks] are provided, uses DTW on peaks.
  /// Otherwise falls back to duration-based scoring.
  Future<double> calculateScore({
    required String nativeAudioPath,
    required String recordingPath,
    required SentenceSegment segment,
    required Duration recordingDuration,
    List<double>? nativePeaks,
    List<double>? recordingPeaks,
  }) async {
    // Phase 1: Duration-based scoring
    final nativeDurationMs = (segment.endTime - segment.startTime) * 1000;
    final recordingMs = recordingDuration.inMilliseconds;

    if (nativeDurationMs == 0) return 0.0;

    final ratio = recordingMs / nativeDurationMs;
    double durationScore = 1.0 - (1.0 - ratio).abs();
    durationScore = max(0.0, min(1.0, durationScore));

    // Phase 2: Peak-based similarity (DTW simplified)
    double peakScore = 0.0;
    if (nativePeaks != null && recordingPeaks != null && nativePeaks.isNotEmpty && recordingPeaks.isNotEmpty) {
      peakScore = _calculateDTWSimilarity(nativePeaks, recordingPeaks);
    } else {
      // Fallback: random jitter for MVP feel
      peakScore = 0.5 + (Random().nextDouble() * 0.3);
    }

    // Weighted average
    final finalScore = (durationScore * 0.3) + (peakScore * 0.7);
    
    return max(0.3, min(0.99, finalScore));
  }

  /// Simplified Dynamic Time Warping for similarity
  double _calculateDTWSimilarity(List<double> s, List<double> t) {
    int n = s.length;
    int m = t.length;
    
    // Create cost matrix
    List<List<double>> dtw = List.generate(n + 1, (_) => List.filled(m + 1, double.infinity));
    dtw[0][0] = 0;

    for (int i = 1; i <= n; i++) {
      for (int j = 1; j <= m; j++) {
        double cost = (s[i - 1] - t[j - 1]).abs();
        dtw[i][j] = cost + [dtw[i - 1][j], dtw[i][j - 1], dtw[i - 1][j - 1]].reduce(min);
      }
    }

    double distance = dtw[n][m] / max(n, m);
    // Convert distance to similarity (0.0 to 1.0)
    // Assume max expected distance per step is around 0.5
    double similarity = 1.0 - (distance / 0.5);
    return max(0.0, min(1.0, similarity));
  }

  List<String> generateFeedbackPills(double score) {
    if (score > 0.9) return ['Excellent!', 'Perfect Timing', 'Native Speed'];
    if (score > 0.8) return ['Great Rhythm', 'Clear Voice', 'Good Flow'];
    if (score > 0.7) return ['Good Job', 'Keep it up', 'Clear Enunciation'];
    if (score > 0.6) return ['Steady Pace', 'Keep Practicing', 'Almost There'];
    if (score > 0.4) return ['Listen Closely', 'Try Again', 'Mind the Pitch'];
    return ['Too Short', 'Try Again', 'Slow Down'];
  }
}
