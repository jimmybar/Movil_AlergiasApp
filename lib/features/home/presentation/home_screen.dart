import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_alergias/l10n/app_localizations.dart';
import '../../../core/providers/providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homeTitle),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            onSelected: (value) {
              ref.read(localeProvider.notifier).setLocale(value);
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'es',
                child: Text(l10n.spanish),
              ),
              PopupMenuItem(
                value: 'en',
                child: Text(l10n.english),
              ),
            ],
          )
        ],
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          _buildMenuCard(
            context,
            title: l10n.profileTitle,
            icon: Icons.person,
            color: Colors.blue,
            onTap: () => context.push('/profile'),
          ),
          _buildMenuCard(
            context,
            title: l10n.scannerTitle,
            icon: Icons.qr_code_scanner,
            color: Colors.green,
            onTap: () => context.push('/scanner'),
          ),
          _buildMenuCard(
            context,
            title: l10n.historyTitle,
            icon: Icons.history,
            color: Colors.orange,
            onTap: () => context.push('/history'),
          ),
          _buildMenuCard(
            context,
            title: l10n.recommendationsTitle,
            icon: Icons.lightbulb,
            color: Colors.purple,
            onTap: () => context.push('/recommendations'),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
