import 'package:flutter/material.dart';
import '../../domain/strength_checker/strength_checker.dart';

class StrengthMeterWidget extends StatelessWidget {
  final String password;

  const StrengthMeterWidget({super.key, required this.password});

  @override
  Widget build(BuildContext context) {
    final entropy = StrengthChecker.calculateEntropy(password);
    final strength = StrengthChecker.getStrengthLevel(entropy);
    final crackTime = StrengthChecker.getCrackTimeEstimate(entropy);

    Color color;
    String label;
    double progress;

    switch (strength) {
      case PasswordStrength.weak:
        color = Colors.redAccent;
        label = 'Weak';
        progress = 0.25;
        break;
      case PasswordStrength.medium:
        color = Colors.orangeAccent;
        label = 'Medium';
        progress = 0.50;
        break;
      case PasswordStrength.strong:
        color = Colors.green;
        label = 'Strong';
        progress = 0.75;
        break;
      case PasswordStrength.veryStrong:
        color = Colors.teal;
        label = 'Very Strong';
        progress = 1.0;
        break;
    }

    // Edge case empty 
    if (password.isEmpty) {
      color = Colors.grey;
      label = 'Invalid';
      progress = 0.0;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
            Text('Crack time: $crackTime', style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            color: color,
            minHeight: 8,
          ),
        ),
      ],
    );
  }
}
