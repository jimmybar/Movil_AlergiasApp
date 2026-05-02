import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_alergias/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import '../../../core/providers/providers.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final historyItems = ref.watch(historyProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.historyTitle),
      ),
      body: historyItems.isEmpty
          ? Center(
              child: Text(l10n.historyEmpty),
            )
          : ListView.builder(
              itemCount: historyItems.length,
              itemBuilder: (context, index) {
                final item = historyItems[index];
                return ListTile(
                  leading: Icon(
                    item.isSafe ? Icons.check_circle : Icons.warning,
                    color: item.isSafe ? Colors.green : Colors.red,
                  ),
                  title: Text(item.productName),
                  subtitle: Text(DateFormat.yMMMd().add_Hm().format(item.date)),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(item.productName),
                        content: SingleChildScrollView(
                          child: Text(item.scannedText),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('OK'),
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
}
