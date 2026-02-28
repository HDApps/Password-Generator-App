import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.security, size: 64, color: Colors.white),
                  SizedBox(height: 8),
                  Text('PassGen Pro', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Generator'),
            onTap: () {
              context.pop(); // close drawer
              context.go('/');
            },
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('History'),
            onTap: () {
              context.pop();
              context.push('/history');
            },
          ),
          ListTile(
            leading: const Icon(Icons.lock),
            title: const Text('Password Vault'),
            onTap: () {
              context.pop();
              context.push('/vault');
            },
          ),
          ListTile(
            leading: const Icon(Icons.check_circle_outline),
            title: const Text('Strength Checker'),
            onTap: () {
              context.pop();
              context.push('/checker');
            },
          ),
          ListTile(
            leading: const Icon(Icons.lightbulb_outline),
            title: const Text('Security Tips'),
            onTap: () {
              context.pop();
              context.push('/tips');
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              context.pop();
              context.push('/settings');
            },
          ),
        ],
      ),
    );
  }
}
