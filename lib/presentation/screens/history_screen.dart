import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import '../../data/local_db/hive_service.dart';
import '../../data/models/password_history.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Password History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Clear All',
            onPressed: () => _confirmClear(context),
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: HiveService.historyBox.listenable(),
        builder: (context, Box<PasswordHistory> box, _) {
          if (box.isEmpty) {
            return const Center(child: Text('No password history found.'));
          }

          final items = box.values.toList().reversed.toList();

          return ListView.separated(
            itemCount: items.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final item = items[index];
              final dateString = DateFormat('MMM d, yyyy - h:mm a').format(item.timestamp);
              
              return _HistoryListItem(
                item: item,
                dateString: dateString,
                onDelete: () => HiveService.deleteHistoryAt(items.length - 1 - index), // Original index
              );
            },
          );
        },
      ),
    );
  }

  void _confirmClear(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear History'),
        content: const Text('Are you sure you want to delete all password history?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('CANCEL')),
          TextButton(
            onPressed: () {
              HiveService.clearHistory();
              Navigator.pop(ctx);
            },
            child: const Text('CLEAR', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _HistoryListItem extends StatefulWidget {
  final PasswordHistory item;
  final String dateString;
  final VoidCallback onDelete;

  const _HistoryListItem({
    required this.item,
    required this.dateString,
    required this.onDelete,
  });

  @override
  State<_HistoryListItem> createState() => _HistoryListItemState();
}

class _HistoryListItemState extends State<_HistoryListItem> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: _getStrengthColor(widget.item.strength),
        child: const Icon(Icons.vpn_key, color: Colors.white),
      ),
      title: Text(
        _obscured ? '••••••••••••' : widget.item.password,
        style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
      ),
      subtitle: Text('${widget.item.strength} • ${widget.dateString}'),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: Icon(_obscured ? Icons.visibility : Icons.visibility_off),
            onPressed: () => setState(() => _obscured = !_obscured),
          ),
          IconButton(
            icon: const Icon(Icons.copy),
            onPressed: () {
              Clipboard.setData(ClipboardData(text: widget.item.password));
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copied!')));
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: widget.onDelete,
          ),
        ],
      ),
    );
  }

  Color _getStrengthColor(String strength) {
    switch (strength) {
      case 'weak': return Colors.red;
      case 'medium': return Colors.orange;
      case 'strong': return Colors.green;
      case 'veryStrong': return Colors.teal;
      default: return Colors.grey;
    }
  }
}
