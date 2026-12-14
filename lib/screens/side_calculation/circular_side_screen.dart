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

class CircularSideScreen extends StatefulWidget {
  final HistoryRecord? initialRecord;
  const CircularSideScreen({Key? key, this.initialRecord}) : super(key: key);

  @override
  State<CircularSideScreen> createState() => _CircularSideScreenState();
}

class _CircularSideScreenState extends State<CircularSideScreen> {
  final TextEditingController _amountController = TextEditingController();
  LandUnit _selectedLandUnit = LandUnit.shotok;

  final CalculationService _calc = CalculationService();
  final HistoryService _history = HistoryService();

  @override
  void initState() {
    super.initState();
    if (widget.initialRecord != null) {
      final data = widget.initialRecord!.inputData;
      if (data != null) {
        _amountController.text = data['landAmount']?.toString() ?? '';
        if (data['landUnit'] != null) {
          _selectedLandUnit = LandUnit.values.firstWhere(
            (u) => u.name == data['landUnit'],
            orElse: () => LandUnit.shotok,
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
    _amountController.dispose();
    super.dispose();
  }

  void _convert({bool saveToHistory = true}) {
    final l10n = context.l10n;

    final landAmount = double.tryParse(_amountController.text.trim()) ?? 0.0;
    if (!landAmount.isFinite || landAmount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.please_enter_valid_amount_of_land)),
      );
      return;
    }

    final SideCalculationResult result;
    try {
      result = _calc.calculateCircularDimensions(
        landAmount: landAmount,
        landUnit: _selectedLandUnit,
        l10n: l10n,
      );
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.calculation_error)),
      );
      return;
    }

    if (saveToHistory) {
      _history.addRecord(
        HistoryRecord(
          id: HistoryRecord.generateId(),
          title: l10n.history_title_circular_dimensions_calculation,
          category: 'Side Calculation',
          screenType: 'circular_side',
          inputData: {
            'landAmount': _amountController.text.trim(),
            'landUnit': _selectedLandUnit.name,
          },
          inputsDescription: '$landAmount ${_selectedLandUnit.localizedName(l10n)}',
          resultPrimary: '${l10n.radius}: ${result.feetPart} ft ${result.inchPart.toStringAsFixed(2)} in',
          details: {
            '${l10n.detail_area}': '$landAmount ${_selectedLandUnit.localizedName(l10n)}',
            '${l10n.radius}': '${result.feetPart} ft ${result.inchPart.toStringAsFixed(2)} in',
            '${l10n.diameter}': result.extraDimensions?['Diameter'] ?? '',
          },
          timestamp: DateTime.now(),
        ),
      );
    }

    ResultModal.showSideResult(
      context: context,
      title: l10n.circular_dimensions,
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
          l10n.circular,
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
                _selectedLandUnit = LandUnit.shotok;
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
                selectedUnit: _selectedLandUnit,
                onUnitChanged: (u) => setState(() => _selectedLandUnit = u),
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
