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

class RectangularScreen extends StatefulWidget {
  final HistoryRecord? initialRecord;
  const RectangularScreen({Key? key, this.initialRecord}) : super(key: key);

  @override
  State<RectangularScreen> createState() => _RectangularScreenState();
}

class _RectangularScreenState extends State<RectangularScreen> {
  final TextEditingController _lengthController = TextEditingController();
  final TextEditingController _lengthInchController = TextEditingController();
  LinearUnit _lengthUnit = LinearUnit.foot;

  final TextEditingController _widthController = TextEditingController();
  final TextEditingController _widthInchController = TextEditingController();
  LinearUnit _widthUnit = LinearUnit.foot;

  final CalculationService _calc = CalculationService();
  final HistoryService _history = HistoryService();

  @override
  void initState() {
    super.initState();
    if (widget.initialRecord != null) {
      final data = widget.initialRecord!.inputData;
      if (data != null) {
        _lengthController.text = data['length']?.toString() ?? '';
        _lengthInchController.text = data['lengthInches']?.toString() ?? '';
        if (data['lengthUnit'] != null) {
          _lengthUnit = LinearUnit.values.firstWhere(
            (u) => u.name == data['lengthUnit'],
            orElse: () => LinearUnit.foot,
          );
        }
        _widthController.text = data['width']?.toString() ?? '';
        _widthInchController.text = data['widthInches']?.toString() ?? '';
        if (data['widthUnit'] != null) {
          _widthUnit = LinearUnit.values.firstWhere(
            (u) => u.name == data['widthUnit'],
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
    _lengthInchController.dispose();
    _widthController.dispose();
    _widthInchController.dispose();
    super.dispose();
  }

  void _calculate({bool saveToHistory = true}) {
    final l10n = context.l10n;
    final lengthVal = double.tryParse(_lengthController.text.trim()) ?? 0.0;
    final lengthInchVal = double.tryParse(_lengthInchController.text.trim()) ?? 0.0;
    final widthVal = double.tryParse(_widthController.text.trim()) ?? 0.0;
    final widthInchVal = double.tryParse(_widthInchController.text.trim()) ?? 0.0;

    final lengthFeet = _calc.parseLengthToFeet(
      primaryValue: lengthVal,
      inches: lengthInchVal,
      unit: _lengthUnit,
    );

    final widthFeet = _calc.parseLengthToFeet(
      primaryValue: widthVal,
      inches: widthInchVal,
      unit: _widthUnit,
    );

    if (!lengthFeet.isFinite || !widthFeet.isFinite ||
        lengthFeet <= 0 || widthFeet <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.please_enter_valid_length_width)),
      );
      return;
    }

    final result = _calc.calculateRectangularArea(lengthFeet, widthFeet, l10n: l10n);

    if (saveToHistory) {
      _history.addRecord(
        HistoryRecord(
          id: HistoryRecord.generateId(),
          title: l10n.history_title_rectangular_plot,
          category: 'Amount of Land',
          screenType: 'rectangular',
          inputData: {
            'length': _lengthController.text.trim(),
            'lengthInches': _lengthInchController.text.trim(),
            'lengthUnit': _lengthUnit.name,
            'width': _widthController.text.trim(),
            'widthInches': _widthInchController.text.trim(),
            'widthUnit': _widthUnit.name,
          },
          inputsDescription: '${l10n.history_abbr_l}: $lengthVal ${_lengthUnit.symbol}, ${l10n.history_abbr_w}: $widthVal ${_widthUnit.symbol}',
          resultPrimary: '${result.sqFeet.toStringAsFixed(2)} sq ft',
          details: {
            '${l10n.length}': '$lengthVal ${_lengthUnit.localizedName(l10n)}',
            '${l10n.width}': '$widthVal ${_widthUnit.localizedName(l10n)}',
            'Shotok': result.getValue(LandUnit.shotok).toStringAsFixed(3),
          },
          timestamp: DateTime.now(),
        ),
      );
    }

    ResultModal.showAreaResult(
      context: context,
      title: l10n.result_title_rectangular_land_area,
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
          l10n.rectangular,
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
                _lengthInchController.clear();
                _widthController.clear();
                _widthInchController.clear();
                _lengthUnit = LinearUnit.foot;
                _widthUnit = LinearUnit.foot;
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
                inchController: _lengthInchController,
                selectedUnit: _lengthUnit,
                onUnitChanged: (unit) => setState(() => _lengthUnit = unit),
              ),
              LengthInputCard(
                title: l10n.width,
                primaryHint: l10n.feet,
                primaryController: _widthController,
                inchController: _widthInchController,
                selectedUnit: _widthUnit,
                onUnitChanged: (unit) => setState(() => _widthUnit = unit),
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
