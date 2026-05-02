import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_alergias/l10n/app_localizations.dart';
import '../../../core/providers/providers.dart';
import '../domain/allergy_model.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final selectedAllergies = ref.watch(allergiesProvider);

    String getAllergyName(AllergyType type) {
      switch (type) {
        case AllergyType.dairy:
          return l10n.dairy;
        case AllergyType.peanuts:
          return l10n.peanuts;
        case AllergyType.gluten:
          return l10n.gluten;
        case AllergyType.soy:
          return l10n.soy;
        case AllergyType.eggs:
          return l10n.eggs;
        case AllergyType.shellfish:
          return l10n.shellfish;
        case AllergyType.nuts:
          return l10n.nuts;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.profileTitle),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              l10n.allergiesSelection,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: AllergyType.values.length,
              itemBuilder: (context, index) {
                final allergy = AllergyType.values[index];
                final isSelected = selectedAllergies.contains(allergy);

                return CheckboxListTile(
                  title: Text(getAllergyName(allergy)),
                  value: isSelected,
                  onChanged: (bool? value) {
                    ref.read(allergiesProvider.notifier).toggleAllergy(allergy);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
