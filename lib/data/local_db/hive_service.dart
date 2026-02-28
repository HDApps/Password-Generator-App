import 'package:hive_flutter/hive_flutter.dart';
import '../../core/constants/app_constants.dart';
import '../models/password_history.dart';
import '../models/vault_entry.dart';

class HiveService {
  static Future<void> init() async {
    Hive.registerAdapter(PasswordHistoryAdapter());
    Hive.registerAdapter(VaultEntryAdapter());

    await Hive.openBox<PasswordHistory>(AppConstants.historyBox);
    await Hive.openBox<VaultEntry>(AppConstants.vaultBox);
  }

  // History Methods
  static Box<PasswordHistory> get historyBox => Hive.box<PasswordHistory>(AppConstants.historyBox);

  static Future<void> addHistory(PasswordHistory history) async {
    if (historyBox.length >= 50) {
      // remove oldest
      final oldestKey = historyBox.keys.first;
      await historyBox.delete(oldestKey);
    }
    await historyBox.add(history);
  }

  static Future<void> clearHistory() async {
    await historyBox.clear();
  }

  static Future<void> deleteHistoryAt(int index) async {
    await historyBox.deleteAt(index);
  }

  // Vault Methods
  static Box<VaultEntry> get vaultBox => Hive.box<VaultEntry>(AppConstants.vaultBox);

  static Future<void> addVaultEntry(VaultEntry entry) async {
    await vaultBox.put(entry.id, entry);
  }

  static Future<void> deleteVaultEntry(String id) async {
    await vaultBox.delete(id);
  }
}
