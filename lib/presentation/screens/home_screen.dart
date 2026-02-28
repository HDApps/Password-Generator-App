import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/generated_passwords_provider.dart';
import '../widgets/password_card.dart';
import '../widgets/strength_meter.dart';
import '../widgets/options_sheet.dart';
import '../widgets/app_drawer.dart';
import '../widgets/ad_banner_widget.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final generatedPasswords = ref.watch(generatedPasswordsProvider);
    final notifier = ref.read(generatedPasswordsProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('PassGen Pro'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // TODO: navigate to settings
            },
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Column(
        children: [
          Expanded(
            child: generatedPasswords.isEmpty
                ? const Center(child: Text('Generate a password to see results'))
                : ListView(
                    padding: const EdgeInsets.all(16.0),
                    children: [
                      // Top section: Passwords
                      ...generatedPasswords.map((pwd) => Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                PasswordCard(
                                  password: pwd,
                                  onRefresh: () => notifier.generatePasswords(),
                                ),
                                const SizedBox(height: 12),
                                StrengthMeterWidget(password: pwd),
                              ],
                            ),
                          )),

                      const Divider(height: 32),

                      // Title for settings sheet
                      const Text(
                        'Generator Options',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),

                      // Options sheet
                      const OptionsSheet(),
                      
                      const SizedBox(height: 24),

                      // Generate Button
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () => notifier.generatePasswords(),
                        child: const Text('GENERATE PASSWORD', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
          ),
          const AdBannerWidget(),
        ],
      ),
    );
  }
}
