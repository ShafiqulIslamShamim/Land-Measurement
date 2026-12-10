import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import '../../l10n/l10n_ext.dart';
import '../../models/units.dart';
import '../../services/custom_units_service.dart';
import '../../theme/app_input_decoration.dart';
import '../../utils/formatters.dart';
import '../../widgets/app_action_button.dart';
import '../../widgets/calculate_button.dart';
import '../../widgets/unit_chip.dart';

class UnitCustomizationScreen extends StatefulWidget {
  const UnitCustomizationScreen({super.key});

  @override
  State<UnitCustomizationScreen> createState() =>
      _UnitCustomizationScreenState();
}

class _UnitCustomizationScreenState extends State<UnitCustomizationScreen> {
  static const List<LandUnit> _unitOrder = [
    LandUnit.squareFeet,
    LandUnit.squareMeter,
    LandUnit.shotok,
    LandUnit.katha,
    LandUnit.bigha,
    LandUnit.acre,
    LandUnit.hectare,
    LandUnit.kora,
    LandUnit.joistho,
    LandUnit.kani,
  ];

  final CustomUnitsService _service = CustomUnitsService();
  final Map<LandUnit, TextEditingController> _controllers = {};
  final Map<LandUnit, LandUnit> _selectedUnits = {};

  @override
  void initState() {
    super.initState();
    for (final unit in CustomUnitsService.customizableUnits) {
      _selectedUnits[unit] = _service.displayUnitFor(unit);
      _controllers[unit] = TextEditingController(
        text: _formatEditable(_service.valueInDisplayUnit(unit)),
      );
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  String _formatEditable(double value) {
    if (!value.isFinite) return '';
    final rounded = value.toStringAsFixed(6);
    if ((value - value.roundToDouble()).abs() < 1e-6) {
      return value.round().toString();
    }
    return rounded.replaceAll(RegExp(r'([.]*0+)(?!.*\d)'), '');
  }

  void _syncFieldsFromService() {
    for (final unit in CustomUnitsService.customizableUnits) {
      _selectedUnits[unit] = _service.displayUnitFor(unit);
      _controllers[unit]!.text = _formatEditable(
        _service.valueInDisplayUnit(unit),
      );
    }
  }

  double? _parsedAmount(LandUnit unit) {
    final parsed = double.tryParse(_controllers[unit]!.text.trim());
    if (parsed == null || !parsed.isFinite || parsed <= 0) return null;
    return parsed;
  }

  /// Resolves the live square-feet preview for each customizable unit based on
  /// current form inputs, mirroring [CustomUnitsService.applyCustomUnits].
  Map<LandUnit, double?> _previewSqFeet() {
    final Map<LandUnit, double?> resolved = {};

    for (final unit in CustomUnitsService.customizableUnits) {
      final amount = _parsedAmount(unit);
      if (amount == null) {
        resolved[unit] = null;
        continue;
      }
      final refUnit = _selectedUnits[unit]!;
      if (!_service.isCustomizable(refUnit)) {
        resolved[unit] = amount * LandUnit.defaultSqFeet(refUnit);
      }
    }

    for (int i = 0; i < CustomUnitsService.customizableUnits.length; i++) {
      for (final unit in CustomUnitsService.customizableUnits) {
        if (resolved.containsKey(unit)) continue;
        final amount = _parsedAmount(unit);
        if (amount == null) continue;
        final refSqFt = resolved[_selectedUnits[unit]!];
        if (refSqFt != null) {
          resolved[unit] = amount * refSqFt;
        }
      }
    }

    for (final unit in CustomUnitsService.customizableUnits) {
      if (resolved.containsKey(unit)) continue;
      final amount = _parsedAmount(unit);
      if (amount == null) continue;
      resolved[unit] = amount * _service.sqFeetFor(_selectedUnits[unit]!);
    }

    return resolved;
  }

  Future<void> _applyChanges() async {
    FocusScope.of(context).unfocus();
    final l10n = context.l10n;
    final Map<LandUnit, CustomUnitInput> inputs = {};

    for (final unit in CustomUnitsService.customizableUnits) {
      final amount = _parsedAmount(unit);
      if (amount == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.please_enter_valid_unit_value(unit.localizedName(l10n)),
            ),
          ),
        );
        return;
      }
      inputs[unit] = CustomUnitInput(
        amount: amount,
        referenceUnit: _selectedUnits[unit]!,
      );
    }

    await _service.applyCustomUnits(inputs);
    if (!mounted) return;

    setState(_syncFieldsFromService);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.custom_units_applied)),
    );
  }

  Future<void> _resetSingleUnit(LandUnit unit) async {
    await _service.resetUnit(unit);
    if (!mounted) return;
    setState(() {
      _selectedUnits[unit] = LandUnit.shotok;
      _controllers[unit]!.text = _formatEditable(
        _service.valueInDisplayUnit(unit),
      );
    });
  }

  Future<void> _resetAllToDefaults() async {
    FocusScope.of(context).unfocus();
    final l10n = context.l10n;
    await _service.resetAll();
    if (!mounted) return;

    setState(_syncFieldsFromService);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.custom_units_reset)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final previews = _previewSqFeet();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.unit_customization,
          style: TextStyle(
            color: colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorScheme.primary),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          AppActionButton(
            icon: Icons.refresh,
            tooltip: l10n.reset_to_defaults,
            margin: const EdgeInsets.only(right: 16),
            onTap: _resetAllToDefaults,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 18),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: colorScheme.primary.withValues(alpha: 0.25),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 20,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.unit_customization_info,
                        style: TextStyle(
                          color: colorScheme.onSurface,
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              for (final unit in CustomUnitsService.customizableUnits)
                _buildUnitCard(
                  context: context,
                  l10n: l10n,
                  unit: unit,
                  previewSqFt: previews[unit],
                ),
              CalculateButton(
                label: l10n.apply_changes,
                icon: const Icon(Icons.check_rounded),
                onPressed: _applyChanges,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUnitCard({
    required BuildContext context,
    required AppLocalizations l10n,
    required LandUnit unit,
    required double? previewSqFt,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final unitName = unit.localizedName(l10n);
    final selectedRefUnit = _selectedUnits[unit]!;
    final defaultShotok =
        LandUnit.defaultSqFeet(unit) / LandUnit.shotokSqFt;
    final defaultSummary =
        '${formatNumber(defaultShotok, l10n: l10n)} ${l10n.unit_shotok}';
    final isDraftDifferent =
        previewSqFt == null ||
        (previewSqFt - LandUnit.defaultSqFeet(unit)).abs() > 1e-6 ||
        _service.isCustomized(unit);

    final availableRefUnits =
        _unitOrder.where((candidate) => candidate != unit).toList();

    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      elevation: 3,
      shadowColor: colorScheme.shadow.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide.none,
      ),
      color: colorScheme.surfaceContainer,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        l10n.value_of_one_unit(unitName),
                        style: TextStyle(
                          color: colorScheme.primary,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (_service.isCustomized(unit)) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            l10n.custom_badge,
                            style: TextStyle(
                              color: colorScheme.onPrimaryContainer,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (isDraftDifferent)
                  IconButton(
                    icon: Icon(
                      Icons.restart_alt_rounded,
                      size: 20,
                      color: colorScheme.primary,
                    ),
                    tooltip: l10n.reset_to_defaults,
                    visualDensity: VisualDensity.compact,
                    onPressed: () => _resetSingleUnit(unit),
                  ),
              ],
            ),
            Text(
              l10n.default_value_label(defaultSummary),
              style: TextStyle(
                color: colorScheme.onSurfaceVariant,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _controllers[unit],
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              onChanged: (_) => setState(() {}),
              style: TextStyle(color: colorScheme.onSurface, fontSize: 15),
              decoration: appInputDecoration(
                context,
                hintText: l10n.enter_value,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: availableRefUnits.map((refUnit) {
                return UnitChip(
                  label: refUnit.localizedName(l10n),
                  isSelected: refUnit == selectedRefUnit,
                  onTap: () {
                    setState(() => _selectedUnits[unit] = refUnit);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            _buildPreviewLine(
              context: context,
              l10n: l10n,
              unitName: unitName,
              amount: _parsedAmount(unit),
              refUnit: selectedRefUnit,
              previewSqFt: previewSqFt,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewLine({
    required BuildContext context,
    required AppLocalizations l10n,
    required String unitName,
    required double? amount,
    required LandUnit refUnit,
    required double? previewSqFt,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    if (amount == null || previewSqFt == null) {
      return Text(
        l10n.please_enter_valid_unit_value(unitName),
        style: TextStyle(
          color: colorScheme.error,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      );
    }

    final formattedAmount = formatNumber(amount, l10n: l10n);
    final refName = refUnit.localizedName(l10n);
    final secondaryText = refUnit == LandUnit.squareFeet
        ? '${formatNumber(previewSqFt / LandUnit.shotokSqFt, l10n: l10n)} ${l10n.unit_shotok}'
        : '${formatNumber(previewSqFt, l10n: l10n)} ${l10n.unit_square_feet}';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '1 $unitName = $formattedAmount $refName ($secondaryText)',
        style: TextStyle(
          color: colorScheme.onSurfaceVariant,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
