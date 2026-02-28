import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../core/constants/app_constants.dart';

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  final box = Hive.box(AppConstants.settingsBox);
  final isDarkMode = box.get('isDarkMode', defaultValue: false) as bool;
  return ThemeModeNotifier(isDarkMode ? ThemeMode.dark : ThemeMode.light);
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier(super.state);

  void toggleTheme() {
    state = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    final box = Hive.box(AppConstants.settingsBox);
    box.put('isDarkMode', state == ThemeMode.dark);
  }
  
  void setTheme(ThemeMode mode) {
    state = mode;
    final box = Hive.box(AppConstants.settingsBox);
    box.put('isDarkMode', state == ThemeMode.dark);
  }
}
