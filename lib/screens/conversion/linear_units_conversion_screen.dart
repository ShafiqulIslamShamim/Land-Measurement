import 'package:material_ui/material_ui.dart';
import '../../l10n/l10n_ext.dart';
import '../../models/history_record.dart';
import '../../models/units.dart';
import '../../services/calculation_service.dart';
import '../../services/history_service.dart';
import '../../widgets/calculate_button.dart';
import '../../widgets/app_action_button.dart';
import '../../widgets/length_input_card.dart';
import '../../widgets/result_modal.dart';

class LinearUnitsConversionScreen extends StatefulWidget {
  final HistoryRecord? initialRecord;
  const LinearUnitsConversionScreen({Key? key, this.initialRecord}) : super(key: key);

  @override
  State<LinearUnitsConversionScreen> createState() => _LinearUnitsConversionScreenState();
}

class _LinearUnitsConversionScreenState extends State<LinearUnitsConversionScreen> {
  final TextEditingController _valueController = TextEditingController();
  final TextEditingController _inchController = TextEditingController();
  LinearUnit _selectedUnit = LinearUnit.foot;

  final CalculationService _calc = CalculationService();
  final HistoryService _history = HistoryService();

  @override
  void initState() {
    super.initState();
    if (widget.initialRecord != null) {
      final data = widget.initialRecord!.inputData;
      if (data != null) {
        _valueController.text = data['value']?.toString() ?? '';
        _inchController.text = data['inches']?.toString() ?? '';
        if (data['unit'] != null) {
          _selectedUnit = LinearUnit.values.firstWhere(
            (u) => u.name == data['unit'],
            orElse: () => LinearUnit.foot,
          );
        }
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _convert(saveToHistory: false);
      });
    }
  }

  @override
  void dispose() {
    _valueController.dispose();
    _inchController.dispose();
    super.dispose();
  }

  void _convert({bool saveToHistory = true}) {
    final l10n = context.l10n;

    final primaryVal = double.tryParse(_valueController.text.trim()) ?? 0.0;
    final inchVal = double.tryParse(_inchController.text.trim()) ?? 0.0;

    final totalFeet = _calc.parseLengthToFeet(
      primaryValue: primaryVal,
      inches: inchVal,
      unit: _selectedUnit,
    );

    // Validate the combined length: `-5 ft + 6 in` and `1e400` must be
    // rejected instead of being converted/saved as valid results.
    if (!totalFeet.isFinite || totalFeet <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.please_enter_valid_length)),
      );
      return;
    }

    final result = _calc.convertLinear(
      primaryValue: primaryVal,
      inches: inchVal,
      fromUnit: _selectedUnit,
    );

    if (saveToHistory) {
      _history.addRecord(
        HistoryRecord(
          id: HistoryRecord.generateId(),
          title: l10n.history_title_linear_units_conversion,
          category: 'Conversion',
          screenType: 'linear_units_conversion',
          inputData: {
            'value': _valueController.text.trim(),
            'inches': _inchController.text.trim(),
            'unit': _selectedUnit.name,
          },
          inputsDescription: '$primaryVal ${_selectedUnit.localizedName(l10n)} ${inchVal > 0 ? "+ $inchVal in" : ""}',
          resultPrimary: '${result.feetPart} ft ${result.inchPart.toStringAsFixed(2)} in',
          details: {
            '${l10n.total_feet}': result.totalFeet.toStringAsFixed(2),
            '${l10n.detail_meters}': (result.valuesByUnit[LinearUnit.meter] ?? 0.0).toStringAsFixed(3),
          },
          timestamp: DateTime.now(),
        ),
      );
    }

    ResultModal.showLinearConversionResult(
      context: context,
      result: result,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.linear_units,
          style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.w700),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorScheme.primary),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          AppActionButton(
            icon: Icons.refresh,
            tooltip: l10n.reset,
            margin: const EdgeInsets.only(right: 16),
            onTap: () {
              setState(() {
                _valueController.clear();
                _inchController.clear();
                _selectedUnit = LinearUnit.foot;
              });
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LengthInputCard(
                title: l10n.length,
                primaryHint: l10n.enter_value_length,
                primaryController: _valueController,
                inchController: _inchController,
                selectedUnit: _selectedUnit,
                onUnitChanged: (unit) => setState(() => _selectedUnit = unit),
              ),
              CalculateButton(
                label: l10n.convert,
                onPressed: _convert,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
