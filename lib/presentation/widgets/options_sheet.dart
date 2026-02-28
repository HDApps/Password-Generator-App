import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/password_settings_provider.dart';

class OptionsSheet extends ConsumerWidget {
  const OptionsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(passwordSettingsProvider);
    final notifier = ref.read(passwordSettingsProvider.notifier);

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Mode Toggle
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Random')),
                ButtonSegment(value: true, label: Text('Memorable')),
              ],
              selected: {settings.memorableMode},
              onSelectionChanged: (Set<bool> newSelection) {
                notifier.toggleMemorableMode(newSelection.first);
              },
            ),
            const SizedBox(height: 16),

            if (!settings.memorableMode) ...[
              // Length Slider
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Length', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(settings.length.toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                ],
              ),
              Slider(
                value: settings.length.toDouble(),
                min: 4,
                max: 64,
                divisions: 60,
                label: settings.length.toString(),
                onChanged: (val) => notifier.updateLength(val),
              ),

              // Toggles
              SwitchListTile(
                title: const Text('Uppercase (A-Z)'),
                value: settings.uppercase,
                onChanged: (val) => notifier.toggleUppercase(val),
              ),
              SwitchListTile(
                title: const Text('Lowercase (a-z)'),
                value: settings.lowercase,
                onChanged: (val) => notifier.toggleLowercase(val),
              ),
              SwitchListTile(
                title: const Text('Numbers (0-9)'),
                value: settings.numbers,
                onChanged: (val) => notifier.toggleNumbers(val),
              ),
              SwitchListTile(
                title: const Text('Symbols (!@#\$)'),
                value: settings.symbols,
                onChanged: (val) => notifier.toggleSymbols(val),
              ),
              SwitchListTile(
                title: const Text('Exclude Similar (i, l, 1, L, o, 0, O)'),
                value: settings.excludeSimilar,
                onChanged: (val) => notifier.toggleExcludeSimilar(val),
              ),
            ] else ...[
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0),
                child: Text(
                  'Memorable mode generates a password combining a random dictionary word, a 4-digit number, and symbols. Example: Tiger!4821#',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],

            const Divider(),
            
            // Count Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Generate Count:', style: TextStyle(fontWeight: FontWeight.bold)),
                DropdownButton<int>(
                  value: settings.count,
                  items: [1, 5, 10].map((int value) {
                    return DropdownMenuItem<int>(
                      value: value,
                      child: Text(value.toString()),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) notifier.updateCount(val);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
