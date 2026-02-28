import 'dart:math';
import '../../core/constants/app_constants.dart';

class PasswordGeneratorEngine {
  static const String _lowercaseChars = 'abcdefghijklmnopqrstuvwxyz';
  static const String _uppercaseChars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  static const String _numberChars = '0123456789';
  static const String _symbolChars = '!@#\$%^&*()-_=+[{]}\\|;:\'",<.>/?';
  static const String _similarChars = 'Il1O0';
  
  static final Random _random = Random.secure();

  static List<String> generate({
    required int length,
    required bool uppercase,
    required bool lowercase,
    required bool numbers,
    required bool symbols,
    required bool excludeSimilar,
    required int count,
    required bool memorableMode,
  }) {
    List<String> passwords = [];
    for (int i = 0; i < count; i++) {
      if (memorableMode) {
        passwords.add(_generateMemorable());
      } else {
        passwords.add(_generateRandom(
          length: length,
          uppercase: uppercase,
          lowercase: lowercase,
          numbers: numbers,
          symbols: symbols,
          excludeSimilar: excludeSimilar,
        ));
      }
    }
    return passwords;
  }

  static String _generateRandom({
    required int length,
    required bool uppercase,
    required bool lowercase,
    required bool numbers,
    required bool symbols,
    required bool excludeSimilar,
  }) {
    String availableChars = '';
    String mandatoryChars = '';

    String safeLowers = _lowercaseChars;
    String safeUppers = _uppercaseChars;
    String safeNumbers = _numberChars;

    if (excludeSimilar) {
      safeLowers = safeLowers.replaceAll(RegExp('[$_similarChars]'), '');
      safeUppers = safeUppers.replaceAll(RegExp('[$_similarChars]'), '');
      safeNumbers = safeNumbers.replaceAll(RegExp('[$_similarChars]'), '');
    }

    if (lowercase) {
      availableChars += safeLowers;
      mandatoryChars += safeLowers[_random.nextInt(safeLowers.length)];
    }
    if (uppercase) {
      availableChars += safeUppers;
      mandatoryChars += safeUppers[_random.nextInt(safeUppers.length)];
    }
    if (numbers) {
      availableChars += safeNumbers;
      mandatoryChars += safeNumbers[_random.nextInt(safeNumbers.length)];
    }
    if (symbols) {
      availableChars += _symbolChars;
      mandatoryChars += _symbolChars[_random.nextInt(_symbolChars.length)];
    }

    if (availableChars.isEmpty) {
      return ''; // No options selected
    }

    String remainingChars = '';
    for (int i = 0; i < length - mandatoryChars.length; i++) {
      remainingChars += availableChars[_random.nextInt(availableChars.length)];
    }

    String finalPassword = mandatoryChars + remainingChars;
    
    // Shuffle the final password
    List<String> chars = finalPassword.split('');
    chars.shuffle(_random);
    return chars.join('');
  }

  static String _generateMemorable() {
    // Format: Word + Number + Symbol (e.g., Tiger@4821!)
    final word1 = AppConstants.defaultWords[_random.nextInt(AppConstants.defaultWords.length)];
    final number = _random.nextInt(10000).toString().padLeft(4, '0');
    final symbolList = ['!', '@', '#', '\$', '%', '^', '&', '*'];
    final symbol1 = symbolList[_random.nextInt(symbolList.length)];
    final symbol2 = symbolList[_random.nextInt(symbolList.length)];
    
    return '$word1$symbol1$number$symbol2';
  }
}
