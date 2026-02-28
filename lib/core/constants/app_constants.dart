import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'PassGen Pro';

  // Hive Box Names
  static const String historyBox = 'historyBox';
  static const String vaultBox = 'vaultBox';
  static const String settingsBox = 'settingsBox';

  // AdMob placeholders (Replace with real IDs for production)
  static const String bannerAdUnitId = 'ca-app-pub-3940256099942544/6300978111'; // Google test ID
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 12.0;

  // Words for memorable passwords
  static const List<String> defaultWords = [
    'Tiger', 'Rocket', 'Ocean', 'Galaxy', 'Dragon', 'Eagle', 'Falcon', 'Panther', 'Shadow',
    'Thunder', 'Lightning', 'Crystal', 'Diamond', 'Ruby', 'Emerald', 'Sapphire', 'Opal',
    'Pearl', 'Amber', 'Jade', 'Titan', 'Ghost', 'Ninja', 'Samurai', 'Knight', 'Wizard'
  ];
}
