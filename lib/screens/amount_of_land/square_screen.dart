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

class SquareScreen extends StatefulWidget {
  final HistoryRecord? initialRecord;
  const SquareScreen({Key? key, this.initialRecord}) : super(key: key);

  @override
  State<SquareScreen> createState() => _SquareScreenState();
}

class _SquareScreenState extends State<SquareScreen> {
  final TextEditingController _lengthController = TextEditingController();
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
        _lengthController.text = data['side']?.toString() ?? '';
        _inchController.text = data['sideInches']?.toString() ?? '';
        if (data['unit'] != null) {
          _selectedUnit = LinearUnit.values.firstWhere(
            (u) => u.name == data['unit'],
            orElse: () => LinearUnit.foot,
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
    _lengthController.dispose();
    _inchController.dispose();
    super.dispose();
  }

  void _calculate({bool saveToHistory = true}) {
    final l10n = context.l10n;
    final primaryVal = double.tryParse(_lengthController.text.trim()) ?? 0.0;
    final inchVal = double.tryParse(_inchController.text.trim()) ?? 0.0;

    final sideFeet = _calc.parseLengthToFeet(
      primaryValue: primaryVal,
      inches: inchVal,
      unit: _selectedUnit,
    );

    // Check the converted value, not just the raw fields: a negative primary
    // plus a positive inch value used to pass the old `<= 0 && <= 0` guard.
    if (!sideFeet.isFinite || sideFeet <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.please_enter_valid_length)),
      );
      return;
    }

    final result = _calc.calculateSquareArea(sideFeet, l10n: l10n);

    if (saveToHistory) {
      _history.addRecord(
        HistoryRecord(
          id: HistoryRecord.generateId(),
          title: l10n.history_title_square_plot,
          category: 'Amount of Land',
          screenType: 'square',
          inputData: {
            'side': _lengthController.text.trim(),
            'sideInches': _inchController.text.trim(),
            'unit': _selectedUnit.name,
          },
          inputsDescription: '${l10n.length}: $primaryVal ${_selectedUnit.localizedName(l10n)} ${inchVal > 0 ? "+ $inchVal in" : ""}',
          resultPrimary: '${result.sqFeet.toStringAsFixed(2)} sq ft',
          details: {
            '${l10n.side}': '$primaryVal ${_selectedUnit.localizedName(l10n)}',
            'Shotok': result.getValue(LandUnit.shotok).toStringAsFixed(3),
            'Katha': result.getValue(LandUnit.katha).toStringAsFixed(3),
          },
          timestamp: DateTime.now(),
        ),
      );
    }

    ResultModal.showAreaResult(
      context: context,
      title: l10n.result_title_square_land_area,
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
          l10n.square,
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
                _lengthController.clear();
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
                primaryHint: l10n.feet,
                primaryController: _lengthController,
                inchController: _inchController,
                selectedUnit: _selectedUnit,
                onUnitChanged: (unit) => setState(() => _selectedUnit = unit),
              ),
              const SizedBox(height: 8),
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
