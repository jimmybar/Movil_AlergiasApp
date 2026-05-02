import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_alergias/l10n/app_localizations.dart';
import '../../../core/providers/providers.dart';
import '../../profile/domain/allergy_model.dart';

class RecommendationsScreen extends ConsumerWidget {
  const RecommendationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final selectedAllergies = ref.watch(allergiesProvider);

    List<String> getRecommendations() {
      if (selectedAllergies.isEmpty) {
        return ['Selecciona alergias en tu perfil para ver recomendaciones.'];
      }

      List<String> tips = [];
      if (selectedAllergies.contains(AllergyType.dairy)) {
        tips.add('Cuidado con la leche, mantequilla, queso y productos que digan "suero" o "caseína". Busca alternativas de origen vegetal.');
      }
      if (selectedAllergies.contains(AllergyType.peanuts) || selectedAllergies.contains(AllergyType.nuts)) {
        tips.add('Revisa siempre las etiquetas de chocolates, cereales y galletas, ya que suelen procesarse en líneas compartidas con nueces o maní.');
      }
      if (selectedAllergies.contains(AllergyType.gluten)) {
        tips.add('Busca productos certificados "Sin Gluten" (Gluten-Free). Evita el trigo, cebada, centeno y la avena no certificada.');
      }
      if (selectedAllergies.contains(AllergyType.soy)) {
        tips.add('La soya está oculta en muchos alimentos procesados, salsas (como la salsa de soya y teriyaki) y como lecitina de soya.');
      }
      if (selectedAllergies.contains(AllergyType.eggs)) {
        tips.add('Evita productos horneados, mayonesa y aderezos que no especifiquen sus ingredientes. Busca albúmina en las etiquetas.');
      }
      if (selectedAllergies.contains(AllergyType.shellfish)) {
        tips.add('Ten extrema precaución en restaurantes de comida de mar debido a la contaminación cruzada.');
      }
      
      return tips;
    }

    final tips = getRecommendations();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.recommendationsTitle),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tips.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Colors.blue),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      tips[index],
                      style: const TextStyle(fontSize: 16),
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
}
