import 'package:flutter/material.dart';
import 'package:njureel/l10n/l10n.dart';

class Select extends StatelessWidget {
  Select({super.key});

  final ValueNotifier<String?> selectedGender = ValueNotifier<String?>(null);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Text(context.l10n.select,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
            const SizedBox(height: 3),
            Container(
              height: 50,
              child: DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: context.l10n.selectSpecialist,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                items: [
                  DropdownMenuItem(
                    value: context.l10n.neurologist,
                    child: Text(context.l10n.neurologist),
                  ),
                  DropdownMenuItem(
                    value: context.l10n.generalist,
                    child: Text(context.l10n.generalist),
                  ),
                  DropdownMenuItem(
                    value: context.l10n.cardiologie,
                    child: Text(context.l10n.cardiologie),
                  ),
                  DropdownMenuItem(
                    value: context.l10n.gynecologue,
                    child: Text(context.l10n.gynecologue),
                  ),
                ],
                onChanged: (value) {
                  selectedGender.value = value;
                },
                value: selectedGender.value,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Méthode pour construire le champ de sélection de genre
  Widget _buildGenderSelector(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Genre", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ValueListenableBuilder<String?>(
            valueListenable: selectedGender,
            builder: (context, value, _) {
              return GestureDetector(
                onTap: () => _showGenderSelectionModal(context),
                child: AbsorbPointer(
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: value ?? "Choisir un genre",
                      prefixIcon: const Icon(Icons.person),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      suffixIcon: const Icon(Icons.arrow_drop_down),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // Méthode pour afficher le modal de sélection du genre
  void _showGenderSelectionModal(BuildContext context) {}
}
