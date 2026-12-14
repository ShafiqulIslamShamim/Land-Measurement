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

class CircularScreen extends StatefulWidget {
  final HistoryRecord? initialRecord;
  const CircularScreen({Key? key, this.initialRecord}) : super(key: key);

  @override
  State<CircularScreen> createState() => _CircularScreenState();
}

class _CircularScreenState extends State<CircularScreen> {
  final TextEditingController _radiusController = TextEditingController();
  final TextEditingController _radiusInchController = TextEditingController();
  LinearUnit _selectedUnit = LinearUnit.foot;

  final CalculationService _calc = CalculationService();
  final HistoryService _history = HistoryService();

  @override
  void initState() {
    super.initState();
    if (widget.initialRecord != null) {
      final data = widget.initialRecord!.inputData;
      if (data != null) {
        _radiusController.text = data['radius']?.toString() ?? '';
        _radiusInchController.text = data['radiusInches']?.toString() ?? '';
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
    _radiusController.dispose();
    _radiusInchController.dispose();
    super.dispose();
  }

  void _calculate({bool saveToHistory = true}) {
    final l10n = context.l10n;
    final primaryVal = double.tryParse(_radiusController.text.trim()) ?? 0.0;
    final inchVal = double.tryParse(_radiusInchController.text.trim()) ?? 0.0;

    final radiusFeet = _calc.parseLengthToFeet(
      primaryValue: primaryVal,
      inches: inchVal,
      unit: _selectedUnit,
    );

    // Validate the converted length so negative/Nan/infinite input cannot be
    // squared into a plausible-looking area.
    if (!radiusFeet.isFinite || radiusFeet <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.please_enter_valid_radius)),
      );
      return;
    }

    final result = _calc.calculateCircularArea(radiusFeet, l10n: l10n);

    if (saveToHistory) {
      _history.addRecord(
        HistoryRecord(
          id: HistoryRecord.generateId(),
          title: l10n.history_title_circular_plot,
          category: 'Amount of Land',
          screenType: 'circular_area',
          inputData: {
            'radius': _radiusController.text.trim(),
            'radiusInches': _radiusInchController.text.trim(),
            'unit': _selectedUnit.name,
          },
          inputsDescription: '${l10n.radius}: $primaryVal ${_selectedUnit.localizedName(l10n)} ${inchVal > 0 ? "+ $inchVal in" : ""}',
          resultPrimary: '${result.sqFeet.toStringAsFixed(2)} sq ft',
          details: {
            '${l10n.radius}': '$primaryVal ${_selectedUnit.localizedName(l10n)}',
            'Shotok': result.getValue(LandUnit.shotok).toStringAsFixed(3),
          },
          timestamp: DateTime.now(),
        ),
      );
    }

    ResultModal.showAreaResult(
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
                _radiusController.clear();
                _radiusInchController.clear();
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
                title: l10n.radius,
                primaryHint: l10n.feet,
                primaryController: _radiusController,
                inchController: _radiusInchController,
                selectedUnit: _selectedUnit,
                onUnitChanged: (unit) => setState(() => _selectedUnit = unit),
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
