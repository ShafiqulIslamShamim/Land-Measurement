import 'package:material_ui/material_ui.dart';
import '../../l10n/l10n_ext.dart';
import '../../models/history_record.dart';
import '../../models/units.dart';
import '../../services/calculation_service.dart';
import '../../services/history_service.dart';
import '../../widgets/calculate_button.dart';
import '../../widgets/length_input_card.dart';
import '../../widgets/result_modal.dart';

class SideBasedScreen extends StatefulWidget {
  final HistoryRecord? initialRecord;
  const SideBasedScreen({Key? key, this.initialRecord}) : super(key: key);

  @override
  State<SideBasedScreen> createState() => _SideBasedScreenState();
}

class _SideBasedScreenState extends State<SideBasedScreen> {
  final TextEditingController _s1Controller = TextEditingController();
  final TextEditingController _s1InchController = TextEditingController();
  LinearUnit _s1Unit = LinearUnit.foot;

  final TextEditingController _s2Controller = TextEditingController();
  final TextEditingController _s2InchController = TextEditingController();
  LinearUnit _s2Unit = LinearUnit.foot;

  final TextEditingController _s3Controller = TextEditingController();
  final TextEditingController _s3InchController = TextEditingController();
  LinearUnit _s3Unit = LinearUnit.foot;

  final CalculationService _calc = CalculationService();
  final HistoryService _history = HistoryService();

  @override
  void initState() {
    super.initState();
    if (widget.initialRecord != null) {
      final data = widget.initialRecord!.inputData;
      if (data != null) {
        _s1Controller.text = data['s1']?.toString() ?? '';
        _s1InchController.text = data['s1In']?.toString() ?? '';
        if (data['s1Unit'] != null) {
          _s1Unit = LinearUnit.values.firstWhere(
            (u) => u.name == data['s1Unit'],
            orElse: () => LinearUnit.foot,
          );
        }
        _s2Controller.text = data['s2']?.toString() ?? '';
        _s2InchController.text = data['s2In']?.toString() ?? '';
        if (data['s2Unit'] != null) {
          _s2Unit = LinearUnit.values.firstWhere(
            (u) => u.name == data['s2Unit'],
            orElse: () => LinearUnit.foot,
          );
        }
        _s3Controller.text = data['s3']?.toString() ?? '';
        _s3InchController.text = data['s3In']?.toString() ?? '';
        if (data['s3Unit'] != null) {
          _s3Unit = LinearUnit.values.firstWhere(
            (u) => u.name == data['s3Unit'],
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
    _s1Controller.dispose();
    _s1InchController.dispose();
    _s2Controller.dispose();
    _s2InchController.dispose();
    _s3Controller.dispose();
    _s3InchController.dispose();
    super.dispose();
  }

  void _calculate({bool saveToHistory = true}) {
    final l10n = context.l10n;

    final s1 = double.tryParse(_s1Controller.text.trim()) ?? 0.0;
    final s1In = double.tryParse(_s1InchController.text.trim()) ?? 0.0;
    final s2 = double.tryParse(_s2Controller.text.trim()) ?? 0.0;
    final s2In = double.tryParse(_s2InchController.text.trim()) ?? 0.0;
    final s3 = double.tryParse(_s3Controller.text.trim()) ?? 0.0;
    final s3In = double.tryParse(_s3InchController.text.trim()) ?? 0.0;

    final s1Feet = _calc.parseLengthToFeet(primaryValue: s1, inches: s1In, unit: _s1Unit);
    final s2Feet = _calc.parseLengthToFeet(primaryValue: s2, inches: s2In, unit: _s2Unit);
    final s3Feet = _calc.parseLengthToFeet(primaryValue: s3, inches: s3In, unit: _s3Unit);

    if (!s1Feet.isFinite || !s2Feet.isFinite || !s3Feet.isFinite ||
        s1Feet <= 0 || s2Feet <= 0 || s3Feet <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.please_enter_valid_sides)),
      );
      return;
    }

    try {
      final result = _calc.calculateTriangleHeron(
        sideAFeet: s1Feet,
        sideBFeet: s2Feet,
        sideCFeet: s3Feet,
        l10n: l10n,
      );

      if (saveToHistory) {
        _history.addRecord(
          HistoryRecord(
            id: HistoryRecord.generateId(),
            title: l10n.history_title_heron_triangle,
            category: 'Amount of Land',
            screenType: 'side_based_triangle',
            inputData: {
              's1': _s1Controller.text.trim(),
              's1In': _s1InchController.text.trim(),
              's1Unit': _s1Unit.name,
              's2': _s2Controller.text.trim(),
              's2In': _s2InchController.text.trim(),
              's2Unit': _s2Unit.name,
              's3': _s3Controller.text.trim(),
              's3In': _s3InchController.text.trim(),
              's3Unit': _s3Unit.name,
            },
            inputsDescription: '${l10n.history_abbr_a}: $s1 ${_s1Unit.symbol}, ${l10n.history_abbr_b}: $s2 ${_s2Unit.symbol}, ${l10n.history_abbr_c}: $s3 ${_s3Unit.symbol}',
            resultPrimary: '${result.sqFeet.toStringAsFixed(2)} sq ft',
            details: {
              '${l10n.detail_side_a}': '$s1 ${_s1Unit.localizedName(l10n)}',
              '${l10n.detail_side_b}': '$s2 ${_s2Unit.localizedName(l10n)}',
              '${l10n.detail_side_c}': '$s3 ${_s3Unit.localizedName(l10n)}',
              'Shotok': result.getValue(LandUnit.shotok).toStringAsFixed(3),
            },
            timestamp: DateTime.now(),
          ),
        );
      }

      ResultModal.showAreaResult(
        context: context,
        title: l10n.result_title_triangular_side_based,
        result: result,
      );
    } catch (e) {
      // ArgumentError carries an already-localized message from the service;
      // never show a raw/unknown exception string to the user.
      final message = e is ArgumentError
          ? e.message.toString()
          : l10n.calculation_error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.side_based),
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
                title: l10n.first_side,
                primaryHint: l10n.feet,
                primaryController: _s1Controller,
                inchController: _s1InchController,
                selectedUnit: _s1Unit,
                onUnitChanged: (unit) => setState(() => _s1Unit = unit),
              ),
              LengthInputCard(
                title: l10n.second_side,
                primaryHint: l10n.feet,
                primaryController: _s2Controller,
                inchController: _s2InchController,
                selectedUnit: _s2Unit,
                onUnitChanged: (unit) => setState(() => _s2Unit = unit),
              ),
              LengthInputCard(
                title: l10n.third_side,
                primaryHint: l10n.feet,
                primaryController: _s3Controller,
                inchController: _s3InchController,
                selectedUnit: _s3Unit,
                onUnitChanged: (unit) => setState(() => _s3Unit = unit),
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
