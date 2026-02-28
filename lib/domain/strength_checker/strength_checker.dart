import 'dart:math';

enum PasswordStrength { weak, medium, strong, veryStrong }

class StrengthChecker {
  static const int _lowercasePool = 26;
  static const int _uppercasePool = 26;
  static const int _numberPool = 10;
  static const int _symbolPool = 32;

  // Assumed guesses per second by an attacker (e.g. 100 Billion per second)
  static const double _guessesPerSecond = 100e9;

  static double calculateEntropy(String password) {
    if (password.isEmpty) return 0.0;

    int poolSize = 0;
    if (RegExp(r'[a-z]').hasMatch(password)) poolSize += _lowercasePool;
    if (RegExp(r'[A-Z]').hasMatch(password)) poolSize += _uppercasePool;
    if (RegExp(r'[0-9]').hasMatch(password)) poolSize += _numberPool;
    if (RegExp(r'[^a-zA-Z0-9]').hasMatch(password)) poolSize += _symbolPool;

    if (poolSize == 0) return 0.0;

    // Entropy = length * log2(poolSize)
    return password.length * (log(poolSize) / log(2));
  }

  static PasswordStrength getStrengthLevel(double entropy) {
    if (entropy < 40) return PasswordStrength.weak;
    if (entropy < 60) return PasswordStrength.medium;
    if (entropy < 80) return PasswordStrength.strong;
    return PasswordStrength.veryStrong;
  }

  static String getCrackTimeEstimate(double entropy) {
    // number of possible combinations = 2^entropy
    double combinations = pow(2, entropy).toDouble();
    double seconds = combinations / _guessesPerSecond;

    if (seconds < 1) return "Instantly";
    if (seconds < 60) return "${seconds.toInt()} seconds";
    
    double minutes = seconds / 60;
    if (minutes < 60) return "${minutes.toInt()} minutes";

    double hours = minutes / 60;
    if (hours < 24) return "${hours.toInt()} hours";

    double days = hours / 24;
    if (days < 365) return "${days.toInt()} days";

    double years = days / 365;
    if (years < 1000) return "${years.toInt()} years";
    if (years < 1e6) return "${(years / 1000).toInt()}k years";
    if (years < 1e9) return "${(years / 1e6).toInt()}m years";
    return "Forever";
  }

  static bool hasDictionaryAttackWarning(String password) {
    // Very basic check. Real implementation would check against a bloom filter of breached passwords.
    // Here we just warn if it contains common patterns.
    final lower = password.toLowerCase();
    if (lower.contains('password') || lower.contains('1234') || lower.contains('admin') || lower.contains('qwerty')) {
      return true;
    }
    return false;
  }
}
