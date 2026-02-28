import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:local_auth/local_auth.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';
import '../../data/local_db/hive_service.dart';
import '../../data/models/vault_entry.dart';

class VaultScreen extends StatefulWidget {
  const VaultScreen({super.key});

  @override
  State<VaultScreen> createState() => _VaultScreenState();
}

class _VaultScreenState extends State<VaultScreen> {
  final LocalAuthentication auth = LocalAuthentication();
  bool _isAuthenticated = false;
  bool _isChecking = true;

  @override
  void initState() {
    super.initState();
    _checkAndAuthenticate();
  }

  Future<void> _checkAndAuthenticate() async {
    try {
      final bool canCheckBiometrics = await auth.canCheckBiometrics;
      final bool isDeviceSupported = await auth.isDeviceSupported();

      if (!canCheckBiometrics || !isDeviceSupported) {
        setState(() {
          _isAuthenticated = true; // fallback for emulator/no hardware
          _isChecking = false;
        });
        return;
      }

      final bool didAuthenticate = await auth.authenticate(
        localizedReason: 'Please authenticate to access your Vault',
        biometricOnly: false,
        persistAcrossBackgrounding: true,
      );

      setState(() {
        _isAuthenticated = didAuthenticate;
        _isChecking = false;
      });
    } catch (e) {
      setState(() {
        _isAuthenticated = true; // fallback
        _isChecking = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isChecking) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (!_isAuthenticated) {
      return Scaffold(
        appBar: AppBar(title: const Text('Password Vault')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock, size: 80, color: Colors.grey),
              const SizedBox(height: 16),
              const Text('Vault is locked', style: TextStyle(fontSize: 20)),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _checkAndAuthenticate,
                icon: const Icon(Icons.fingerprint),
                label: const Text('Unlock'),
              )
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Password Vault')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddEntrySheet(context),
        child: const Icon(Icons.add),
      ),
      body: ValueListenableBuilder(
        valueListenable: HiveService.vaultBox.listenable(),
        builder: (context, Box<VaultEntry> box, _) {
          if (box.isEmpty) {
            return const Center(child: Text('Vault is empty. Add a password!'));
          }

          final items = box.values.toList();

          return ListView.separated(
            padding: const EdgeInsets.all(16.0),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = items[index];
              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: ExpansionTile(
                  leading: const CircleAvatar(child: Icon(Icons.lock)),
                  title: Text(item.title,
                      style:
                      const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(item.username ?? 'No username'),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.key,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 8),
                              Expanded(
                                child: SelectableText(
                                  item.password,
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                          if (item.description != null &&
                              item.description!.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Text('Note: ${item.description}',
                                style: const TextStyle(
                                    color: Colors.grey)),
                          ],
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.copy),
                                onPressed: () {
                                  Clipboard.setData(
                                      ClipboardData(text: item.password));
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(const SnackBar(
                                      content:
                                      Text('Password copied!')));
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete,
                                    color: Colors.red),
                                onPressed: () {
                                  HiveService.deleteVaultEntry(
                                      item.id);
                                },
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showAddEntrySheet(BuildContext context) {
    final titleCtrl = TextEditingController();
    final userCtrl = TextEditingController();
    final passCtrl = TextEditingController();
    final descCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius:
          BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 24,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Add to Vault',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                      labelText: 'Title (e.g. Gmail)')),
              const SizedBox(height: 12),
              TextField(
                  controller: userCtrl,
                  decoration: const InputDecoration(
                      labelText: 'Username or Email')),
              const SizedBox(height: 12),
              TextField(
                  controller: passCtrl,
                  decoration:
                  const InputDecoration(labelText: 'Password')),
              const SizedBox(height: 12),
              TextField(
                  controller: descCtrl,
                  decoration: const InputDecoration(
                      labelText: 'Description (optional)')),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (titleCtrl.text.isEmpty ||
                      passCtrl.text.isEmpty) return;

                  final entry = VaultEntry(
                    id: const Uuid().v4(),
                    title: titleCtrl.text,
                    username: userCtrl.text,
                    password: passCtrl.text,
                    description: descCtrl.text,
                    timestamp: DateTime.now(),
                  );

                  HiveService.addVaultEntry(entry);
                  Navigator.pop(ctx);
                },
                child: const Text('SAVE PASSWORD'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}