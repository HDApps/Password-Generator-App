import 'package:flutter/material.dart';

class TipsScreen extends StatelessWidget {
  const TipsScreen({super.key});

  final List<Map<String, String>> securityTips = const [
    {
      'title': 'Use Long Passwords',
      'desc': 'Length is more important than complexity. A password with 16 or more characters is much harder to crack.',
      'icon': 'straighten',
    },
    {
      'title': 'Avoid Dictionary Words',
      'desc': 'Hackers use automated programs that try millions of common words. Instead, use a mix of random characters or a passphrase.',
      'icon': 'book',
    },
    {
      'title': 'Enable Two-Factor Authentication (2FA)',
      'desc': 'Always enable 2FA on your important accounts. It provides a crucial second layer of security even if your password gets stolen.',
      'icon': 'security',
    },
    {
      'title': 'Never Reuse Passwords',
      'desc': 'Using the same password across multiple sites means a breach on one site puts all your other accounts at risk.',
      'icon': 'content_copy',
    },
    {
      'title': 'Do Not Use Personal Info',
      'desc': 'Avoid using names, birthdates, pet names, or addresses, as these are easily discoverable on social media.',
      'icon': 'person_off',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Security Tips')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: securityTips.length,
        itemBuilder: (context, index) {
          final tip = securityTips[index];
          
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _getIcon(tip['icon']!),
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(tip['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                        const SizedBox(height: 8),
                        Text(tip['desc']!, style: TextStyle(color: Colors.grey[700])),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _getIcon(String name) {
    switch (name) {
      case 'straighten': return Icons.straighten;
      case 'book': return Icons.book;
      case 'security': return Icons.security;
      case 'content_copy': return Icons.content_copy;
      case 'person_off': return Icons.person_off;
      default: return Icons.info;
    }
  }
}
