class DetectionLog {
  DetectionLog({
    required this.text,
    required this.score,
    required this.level,
    required this.timestamp,
  });

  final String text;
  final double score;
  final String level;
  final DateTime timestamp;
}
