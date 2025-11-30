import 'dart:math';

class StringUtils {
  static int levenshtein(String s, String t, {bool caseSensitive = false}) {
    if (!caseSensitive) {
      s = s.toLowerCase();
      t = t.toLowerCase();
    }
    if (s == t) return 0;
    if (s.isEmpty) return t.length;
    if (t.isEmpty) return s.length;

    List<int> v0 = List<int>.generate(t.length + 1, (i) => i);
    List<int> v1 = List<int>.filled(t.length + 1, 0);

    for (int i = 0; i < s.length; i++) {
      v1[0] = i + 1;
      for (int j = 0; j < t.length; j++) {
        int cost = (s[i] == t[j]) ? 0 : 1;
        v1[j + 1] = min(v1[j] + 1, min(v0[j + 1] + 1, v0[j] + cost));
      }
      for (int j = 0; j < v0.length; j++) {
        v0[j] = v1[j];
      }
    }
    return v1[t.length];
  }

  static String? findBestMatch(String input, List<String> options, {int threshold = 3}) {
    String? bestMatch;
    int bestDistance = 100;

    for (final option in options) {
      int distance = levenshtein(input, option);
      if (distance < bestDistance) {
        bestDistance = distance;
        bestMatch = option;
      }
    }

    if (bestDistance <= threshold) {
      return bestMatch;
    }
    return null;
  }
}
