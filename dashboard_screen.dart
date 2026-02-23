class ThreatAnalyzer {
  static const List<String> threatWords = [
    'help',
    'stop',
    'dont touch',
    "don't touch",
    'danger',
    'no',
    'leave me',
    'attack',
    'save me',
  ];

  static const List<String> aggressiveWords = [
    'hit',
    'kill',
    'force',
    'scream',
    'hurt',
    'grab',
    'blood',
  ];

  static double analyze(String text) {
    final lower = text.toLowerCase();
    double score = 0;

    for (final word in threatWords) {
      if (lower.contains(word)) score += 0.2;
    }
    for (final word in aggressiveWords) {
      if (lower.contains(word)) score += 0.15;
    }

    final exclamations = '!'.allMatches(text).length;
    score += (exclamations * 0.05).clamp(0, 0.2);

    return score.clamp(0, 1);
  }

  static String level(double score) {
    if (score >= 0.75) return 'High';
    if (score >= 0.4) return 'Medium';
    return 'Low';
  }
}
