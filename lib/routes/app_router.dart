import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
// Note: We'll create these screens next.
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/history_screen.dart';
import '../presentation/screens/vault_screen.dart';
import '../presentation/screens/strength_checker_screen.dart';
import '../presentation/screens/tips_screen.dart';
import '../presentation/screens/settings_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/history',
      builder: (context, state) => const HistoryScreen(),
    ),
    GoRoute(
      path: '/vault',
      builder: (context, state) => const VaultScreen(),
    ),
    GoRoute(
      path: '/checker',
      builder: (context, state) => const StrengthCheckerScreen(),
    ),
    GoRoute(
      path: '/tips',
      builder: (context, state) => const TipsScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
