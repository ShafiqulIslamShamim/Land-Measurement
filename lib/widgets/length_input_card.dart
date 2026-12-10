import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/l10n_ext.dart';
import '../models/units.dart';
import '../theme/app_input_decoration.dart';
import 'input_card.dart';
import 'unit_chip.dart';

class LengthInputCard extends StatelessWidget {
  final String title;
  final String primaryHint;
  final TextEditingController primaryController;
  final TextEditingController inchController;
  final LinearUnit selectedUnit;
  final ValueChanged<LinearUnit> onUnitChanged;
  final List<LinearUnit> availableUnits;

  const LengthInputCard({
    Key? key,
    required this.title,
    this.primaryHint = 'Feet',
    required this.primaryController,
    required this.inchController,
    required this.selectedUnit,
    required this.onUnitChanged,
    this.availableUnits = LinearUnit.values,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final isFeet = selectedUnit == LinearUnit.foot;

    return InputCard(
      title: title,
      children: [
        if (isFeet)
          Row(
            children: [
              Expanded(
                flex: 5,
                child: TextField(
                  controller: primaryController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  style: TextStyle(color: colorScheme.onSurface, fontSize: 15),
                  decoration: appInputDecoration(
                    context,
                    hintText: primaryHint,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 5,
                child: TextField(
                  controller: inchController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  maxLength: 5,
                  buildCounter: (context,
                          {required currentLength,
                          required isFocused,
                          maxLength}) =>
                      null,
                  style: TextStyle(color: colorScheme.onSurface, fontSize: 15),
                  decoration: appInputDecoration(
                    context,
                    hintText: l10n.inch_if_any,
                  ),
                ),
              ),
            ],
          )
        else
          TextField(
            controller: primaryController,
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
            style: TextStyle(color: colorScheme.onSurface, fontSize: 15),
            decoration: appInputDecoration(
              context,
              hintText: _isFeetHint(primaryHint, l10n)
                  ? selectedUnit.localizedName(l10n)
                  : primaryHint,
            ),
          ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: availableUnits.map((unit) {
            final isSelected = unit == selectedUnit;
            return UnitChip(
              label: unit.localizedName(l10n),
              isSelected: isSelected,
              onTap: () {
                if (unit != LinearUnit.foot) {
                  inchController.clear();
                }
                onUnitChanged(unit);
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  bool _isFeetHint(String hint, AppLocalizations l10n) {
    return hint == 'Feet' ||
        hint == 'Foot' ||
        hint == l10n.feet ||
        hint == l10n.unit_foot;
  }
}
