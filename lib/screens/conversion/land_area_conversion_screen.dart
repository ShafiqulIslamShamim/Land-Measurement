import 'package:material_ui/material_ui.dart';
import '../../l10n/l10n_ext.dart';
import '../../models/history_record.dart';
import '../../models/units.dart';
import '../../services/calculation_service.dart';
import '../../services/history_service.dart';
import '../../widgets/calculate_button.dart';
import '../../widgets/app_action_button.dart';
import '../../widgets/area_input_card.dart';
import '../../widgets/result_modal.dart';

class LandAreaConversionScreen extends StatefulWidget {
  final HistoryRecord? initialRecord;
  const LandAreaConversionScreen({Key? key, this.initialRecord}) : super(key: key);

  @override
  State<LandAreaConversionScreen> createState() => _LandAreaConversionScreenState();
}

class _LandAreaConversionScreenState extends State<LandAreaConversionScreen> {
  final TextEditingController _amountController = TextEditingController();
  LandUnit _selectedUnit = LandUnit.shotok;

  final CalculationService _calc = CalculationService();
  final HistoryService _history = HistoryService();

  @override
  void initState() {
    super.initState();
    if (widget.initialRecord != null) {
      final data = widget.initialRecord!.inputData;
      if (data != null) {
        _amountController.text = data['amount']?.toString() ?? '';
        if (data['unit'] != null) {
          _selectedUnit = LandUnit.values.firstWhere(
            (u) => u.name == data['unit'],
            orElse: () => LandUnit.shotok,
          );
        }
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _calculate(saveToHistory: false);
      });
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _calculate({bool saveToHistory = true}) {
    final l10n = context.l10n;

    final amount = double.tryParse(_amountController.text.trim()) ?? 0.0;
    if (!amount.isFinite || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.please_enter_valid_amount)),
      );
      return;
    }

    final result = _calc.convertLandArea(
      amount: amount,
      fromUnit: _selectedUnit,
      l10n: l10n,
    );

    if (saveToHistory) {
      _history.addRecord(
        HistoryRecord(
          id: HistoryRecord.generateId(),
          title: l10n.land_area_conversion_title,
          category: 'Conversion',
          screenType: 'land_area_conversion',
          inputData: {
            'amount': _amountController.text.trim(),
            'unit': _selectedUnit.name,
          },
          inputsDescription: '$amount ${_selectedUnit.localizedName(l10n)}',
          resultPrimary: '${result.sqFeet.toStringAsFixed(2)} sq ft',
          details: {
            '${l10n.detail_from}': '$amount ${_selectedUnit.localizedName(l10n)}',
            '${l10n.detail_sq_feet}': result.sqFeet.toStringAsFixed(2),
            'Shotok': result.getValue(LandUnit.shotok).toStringAsFixed(3),
          },
          timestamp: DateTime.now(),
        ),
      );
    }

    ResultModal.showLandAreaConversionResult(
      context: context,
      result: result,
      fromUnit: _selectedUnit,
      fromAmount: amount,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.land_area,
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
                _amountController.clear();
                _selectedUnit = LandUnit.shotok;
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
              AreaInputCard(
                title: l10n.amount_of_land_input,
                hintText: l10n.amount,
                controller: _amountController,
                selectedUnit: _selectedUnit,
                onUnitChanged: (unit) => setState(() => _selectedUnit = unit),
                availableUnits: const [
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
                ],
              ),
              CalculateButton(
                label: l10n.calculate,
                onPressed: _calculate,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
