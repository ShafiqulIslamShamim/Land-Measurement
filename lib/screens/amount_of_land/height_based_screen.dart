import 'package:material_ui/material_ui.dart';
import '../../l10n/l10n_ext.dart';
import '../../models/history_record.dart';
import '../../models/units.dart';
import '../../services/calculation_service.dart';
import '../../services/history_service.dart';
import '../../widgets/calculate_button.dart';
import '../../widgets/length_input_card.dart';
import '../../widgets/result_modal.dart';

class HeightBasedScreen extends StatefulWidget {
  final HistoryRecord? initialRecord;
  const HeightBasedScreen({Key? key, this.initialRecord}) : super(key: key);

  @override
  State<HeightBasedScreen> createState() => _HeightBasedScreenState();
}

class _HeightBasedScreenState extends State<HeightBasedScreen> {
  final TextEditingController _baseController = TextEditingController();
  final TextEditingController _baseInchController = TextEditingController();
  LinearUnit _baseUnit = LinearUnit.foot;

  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _heightInchController = TextEditingController();
  LinearUnit _heightUnit = LinearUnit.foot;

  final CalculationService _calc = CalculationService();
  final HistoryService _history = HistoryService();

  @override
  void initState() {
    super.initState();
    if (widget.initialRecord != null) {
      final data = widget.initialRecord!.inputData;
      if (data != null) {
        _baseController.text = data['base']?.toString() ?? '';
        _baseInchController.text = data['baseInches']?.toString() ?? '';
        if (data['baseUnit'] != null) {
          _baseUnit = LinearUnit.values.firstWhere(
            (u) => u.name == data['baseUnit'],
            orElse: () => LinearUnit.foot,
          );
        }
        _heightController.text = data['height']?.toString() ?? '';
        _heightInchController.text = data['heightInches']?.toString() ?? '';
        if (data['heightUnit'] != null) {
          _heightUnit = LinearUnit.values.firstWhere(
            (u) => u.name == data['heightUnit'],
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
    _baseController.dispose();
    _baseInchController.dispose();
    _heightController.dispose();
    _heightInchController.dispose();
    super.dispose();
  }

  void _calculate({bool saveToHistory = true}) {
    final l10n = context.l10n;

    final baseVal = double.tryParse(_baseController.text.trim()) ?? 0.0;
    final baseInchVal = double.tryParse(_baseInchController.text.trim()) ?? 0.0;
    final heightVal = double.tryParse(_heightController.text.trim()) ?? 0.0;
    final heightInchVal = double.tryParse(_heightInchController.text.trim()) ?? 0.0;

    final baseFeet = _calc.parseLengthToFeet(
      primaryValue: baseVal,
      inches: baseInchVal,
      unit: _baseUnit,
    );

    final heightFeet = _calc.parseLengthToFeet(
      primaryValue: heightVal,
      inches: heightInchVal,
      unit: _heightUnit,
    );

    if (!baseFeet.isFinite || !heightFeet.isFinite ||
        baseFeet <= 0 || heightFeet <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.please_enter_valid_base_height)),
      );
      return;
    }

    final result = _calc.calculateTriangleHeightBased(
      baseFeet: baseFeet,
      heightFeet: heightFeet,
      l10n: l10n,
    );

    if (saveToHistory) {
      _history.addRecord(
        HistoryRecord(
          id: HistoryRecord.generateId(),
          title: l10n.history_title_height_based_triangle,
          category: 'Amount of Land',
          screenType: 'height_based_triangle',
          inputData: {
            'base': _baseController.text.trim(),
            'baseInches': _baseInchController.text.trim(),
            'baseUnit': _baseUnit.name,
            'height': _heightController.text.trim(),
            'heightInches': _heightInchController.text.trim(),
            'heightUnit': _heightUnit.name,
          },
          inputsDescription: '${l10n.base}: $baseVal ${_baseUnit.symbol}, ${l10n.height}: $heightVal ${_heightUnit.symbol}',
          resultPrimary: '${result.sqFeet.toStringAsFixed(2)} sq ft',
          details: {
            '${l10n.base}': '$baseVal ${_baseUnit.localizedName(l10n)}',
            '${l10n.height}': '$heightVal ${_heightUnit.localizedName(l10n)}',
            'Shotok': result.getValue(LandUnit.shotok).toStringAsFixed(3),
          },
          timestamp: DateTime.now(),
        ),
      );
    }

    ResultModal.showAreaResult(
      context: context,
      title: l10n.result_title_triangular_height_based,
      result: result,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.height_based),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LengthInputCard(
                title: l10n.base,
                primaryHint: l10n.feet,
                primaryController: _baseController,
                inchController: _baseInchController,
                selectedUnit: _baseUnit,
                onUnitChanged: (unit) => setState(() => _baseUnit = unit),
              ),
              LengthInputCard(
                title: l10n.height,
                primaryHint: l10n.feet,
                primaryController: _heightController,
                inchController: _heightInchController,
                selectedUnit: _heightUnit,
                onUnitChanged: (unit) => setState(() => _heightUnit = unit),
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
