import 'package:material_ui/material_ui.dart';
import '../../l10n/l10n_ext.dart';
import '../../models/history_record.dart';
import '../../models/units.dart';
import '../../services/calculation_service.dart';
import '../../services/history_service.dart';
import '../../widgets/calculate_button.dart';
import '../../widgets/app_action_button.dart';
import '../../widgets/area_input_card.dart';
import '../../widgets/length_input_card.dart';
import '../../widgets/result_modal.dart';

class QuadrilateralSideScreen extends StatefulWidget {
  final HistoryRecord? initialRecord;
  const QuadrilateralSideScreen({Key? key, this.initialRecord}) : super(key: key);

  @override
  State<QuadrilateralSideScreen> createState() => _QuadrilateralSideScreenState();
}

class _QuadrilateralSideScreenState extends State<QuadrilateralSideScreen> {
  final TextEditingController _amountController = TextEditingController();
  LandUnit _selectedLandUnit = LandUnit.shotok;

  final TextEditingController _sideController = TextEditingController();
  final TextEditingController _sideInchController = TextEditingController();
  LinearUnit _selectedLinearUnit = LinearUnit.foot;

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
        _sideController.text = data['side']?.toString() ?? '';
        _sideInchController.text = data['sideInches']?.toString() ?? '';
        if (data['sideUnit'] != null) {
          _selectedLinearUnit = LinearUnit.values.firstWhere(
            (u) => u.name == data['sideUnit'],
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
    _amountController.dispose();
    _sideController.dispose();
    _sideInchController.dispose();
    super.dispose();
  }

  void _convert({bool saveToHistory = true}) {
    final l10n = context.l10n;

    final landAmount = double.tryParse(_amountController.text.trim()) ?? 0.0;
    final sideVal = double.tryParse(_sideController.text.trim()) ?? 0.0;
    final inchVal = double.tryParse(_sideInchController.text.trim()) ?? 0.0;

    if (!landAmount.isFinite || landAmount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.please_enter_valid_amount_of_land)),
      );
      return;
    }

    final sideFeet = _calc.parseLengthToFeet(
      primaryValue: sideVal,
      inches: inchVal,
      unit: _selectedLinearUnit,
    );

    if (!sideFeet.isFinite || sideFeet <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.please_enter_valid_first_side)),
      );
      return;
    }

    try {
      final result = _calc.calculateQuadrilateralSide(
        landAmount: landAmount,
        landUnit: _selectedLandUnit,
        firstSideFeet: sideFeet,
        l10n: l10n,
      );

      if (saveToHistory) {
        _history.addRecord(
          HistoryRecord(
            id: HistoryRecord.generateId(),
            title: l10n.history_title_quadrilateral_side_calculation,
            category: 'Side Calculation',
            screenType: 'quadrilateral_side',
            inputData: {
              'landAmount': _amountController.text.trim(),
              'landUnit': _selectedLandUnit.name,
              'side': _sideController.text.trim(),
              'sideInches': _sideInchController.text.trim(),
              'sideUnit': _selectedLinearUnit.name,
            },
            inputsDescription: '$landAmount ${_selectedLandUnit.localizedName(l10n)}, ${l10n.side}: $sideVal ${_selectedLinearUnit.symbol}',
            resultPrimary: '${result.feetPart} ft ${result.inchPart.toStringAsFixed(2)} in',
            details: {
              '${l10n.detail_area}': '$landAmount ${_selectedLandUnit.localizedName(l10n)}',
              '${l10n.first_side}': '$sideVal ${_selectedLinearUnit.localizedName(l10n)}',
              '${l10n.detail_calculated_side}': '${result.feetPart} ft ${result.inchPart.toStringAsFixed(2)} in',
            },
            timestamp: DateTime.now(),
          ),
        );
      }

      ResultModal.showSideResult(
        context: context,
        title: l10n.second_side_result,
        result: result,
      );
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.calculation_error)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.quadrilateral,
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
                _sideController.clear();
                _sideInchController.clear();
                _selectedLandUnit = LandUnit.shotok;
                _selectedLinearUnit = LinearUnit.foot;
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
              LengthInputCard(
                title: l10n.first_side,
                primaryHint: l10n.feet,
                primaryController: _sideController,
                inchController: _sideInchController,
                selectedUnit: _selectedLinearUnit,
                onUnitChanged: (u) => setState(() => _selectedLinearUnit = u),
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
