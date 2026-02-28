
import 'package:flutter_riverpod/legacy.dart';

class PasswordSettings {
  final int length;
  final bool uppercase;
  final bool lowercase;
  final bool numbers;
  final bool symbols;
  final bool excludeSimilar;
  final int count;
  final bool memorableMode;

  PasswordSettings({
    this.length = 16,
    this.uppercase = true,
    this.lowercase = true,
    this.numbers = true,
    this.symbols = true,
    this.excludeSimilar = false,
    this.count = 1,
    this.memorableMode = false,
  });

  PasswordSettings copyWith({
    int? length,
    bool? uppercase,
    bool? lowercase,
    bool? numbers,
    bool? symbols,
    bool? excludeSimilar,
    int? count,
    bool? memorableMode,
  }) {
    return PasswordSettings(
      length: length ?? this.length,
      uppercase: uppercase ?? this.uppercase,
      lowercase: lowercase ?? this.lowercase,
      numbers: numbers ?? this.numbers,
      symbols: symbols ?? this.symbols,
      excludeSimilar: excludeSimilar ?? this.excludeSimilar,
      count: count ?? this.count,
      memorableMode: memorableMode ?? this.memorableMode,
    );
  }
}

class PasswordSettingsNotifier extends StateNotifier<PasswordSettings> {
  PasswordSettingsNotifier() : super(PasswordSettings());

  void updateLength(double value) => state = state.copyWith(length: value.toInt());
  void toggleUppercase(bool value) => state = state.copyWith(uppercase: value);
  void toggleLowercase(bool value) => state = state.copyWith(lowercase: value);
  void toggleNumbers(bool value) => state = state.copyWith(numbers: value);
  void toggleSymbols(bool value) => state = state.copyWith(symbols: value);
  void toggleExcludeSimilar(bool value) => state = state.copyWith(excludeSimilar: value);
  void updateCount(int value) => state = state.copyWith(count: value);
  void toggleMemorableMode(bool value) => state = state.copyWith(memorableMode: value);
}

final passwordSettingsProvider = StateNotifierProvider<PasswordSettingsNotifier, PasswordSettings>((ref) {
  return PasswordSettingsNotifier();
});
