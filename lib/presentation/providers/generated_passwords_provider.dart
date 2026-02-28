
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:uuid/uuid.dart';
import '../../domain/password_generator/password_generator.dart';
import '../../domain/strength_checker/strength_checker.dart';
import '../../data/models/password_history.dart';
import '../../data/local_db/hive_service.dart';
import 'password_settings_provider.dart';

final generatedPasswordsProvider = StateNotifierProvider<GeneratedPasswordsNotifier, List<String>>((ref) {
  return GeneratedPasswordsNotifier(ref);
});

class GeneratedPasswordsNotifier extends StateNotifier<List<String>> {
  final Ref ref;

  GeneratedPasswordsNotifier(this.ref) : super([]) {
    generatePasswords(); // Auto-generate on init
  }

  Future<void> generatePasswords() async {
    final settings = ref.read(passwordSettingsProvider);
    
    // Validate bounds
    if (!settings.lowercase && !settings.uppercase && !settings.numbers && !settings.symbols && !settings.memorableMode) {
      state = [];
      return;
    }

    final passwords = PasswordGeneratorEngine.generate(
      length: settings.length,
      uppercase: settings.uppercase,
      lowercase: settings.lowercase,
      numbers: settings.numbers,
      symbols: settings.symbols,
      excludeSimilar: settings.excludeSimilar,
      count: settings.count,
      memorableMode: settings.memorableMode,
    );
    
    state = passwords;

    // Save history (only first one to avoid spam, or all if preferred. We'll save all if count > 0)
    for (String pwd in passwords) {
      final strengthLvl = StrengthChecker.getStrengthLevel(StrengthChecker.calculateEntropy(pwd));
      
      final historyEntry = PasswordHistory(
        id: const Uuid().v4(),
        password: pwd,
        strength: strengthLvl.name,
        timestamp: DateTime.now(),
      );
      
      await HiveService.addHistory(historyEntry);
    }
  }
}
