import 'package:material_ui/material_ui.dart';

import '../l10n/l10n_ext.dart';
import '../models/units.dart';
import '../theme/app_input_decoration.dart';
import 'input_card.dart';
import 'unit_chip.dart';

class AreaInputCard extends StatelessWidget {
  final String title;
  final String hintText;
  final TextEditingController controller;
  final LandUnit selectedUnit;
  final ValueChanged<LandUnit> onUnitChanged;
  final List<LandUnit> availableUnits;

  const AreaInputCard({
    Key? key,
    this.title = 'Amount of land',
    this.hintText = 'Amount',
    required this.controller,
    required this.selectedUnit,
    required this.onUnitChanged,
    this.availableUnits = LandUnit.values,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return InputCard(
      title: (title == 'Amount of land') ? l10n.amount_of_land_input : title,
      children: [
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: TextStyle(color: colorScheme.onSurface, fontSize: 15),
          decoration: appInputDecoration(
            context,
            hintText: (hintText == 'Amount') ? l10n.amount : hintText,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: availableUnits.map((unit) {
            return UnitChip(
              label: unit.localizedName(l10n),
              isSelected: unit == selectedUnit,
              onTap: () => onUnitChanged(unit),
            );
          }).toList(),
        ),
      ],
    );
  }
}
