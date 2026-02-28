import 'package:flutter/material.dart';
import '../../domain/strength_checker/strength_checker.dart';
import '../widgets/strength_meter.dart';

class StrengthCheckerScreen extends StatefulWidget {
  const StrengthCheckerScreen({super.key});

  @override
  State<StrengthCheckerScreen> createState() => _StrengthCheckerScreenState();
}

class _StrengthCheckerScreenState extends State<StrengthCheckerScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _obscured = false;
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Strength Checker')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Test your password strength',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
             TextField(
              controller: _controller,
              obscureText: _obscured,
              decoration: InputDecoration(
                labelText: 'Enter password',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: Icon(_obscured ? Icons.visibility : Icons.visibility_off),
                  onPressed: () => setState(() => _obscured = !_obscured),
                ),
              ),
              onChanged: (val) {
                setState(() {}); // Trigger rebuild to update meter
              },
            ),
            const SizedBox(height: 24),
            
            if (_controller.text.isNotEmpty) ...[
              StrengthMeterWidget(password: _controller.text),
              const SizedBox(height: 24),
              
              if (StrengthChecker.hasDictionaryAttackWarning(_controller.text))
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withOpacity(0.1),
                    border: Border.all(color: Colors.redAccent),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Dictionary Warning: This password uses common words and is vulnerable to dictionary attacks.',
                          style: TextStyle(color: Colors.red[800], fontWeight: FontWeight.w500),
                        ),
                      )
                    ],
                  ),
                )
            ],
          ],
        ),
      ),
    );
  }
}
