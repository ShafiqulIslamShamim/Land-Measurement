import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n_ext.dart';
import '../../models/history_record.dart';
import '../../models/units.dart';
import '../../services/calculation_service.dart';
import '../../services/history_service.dart';
import '../../theme/app_input_decoration.dart';
import '../../widgets/calculate_button.dart';
import '../../widgets/app_action_button.dart';
import '../../widgets/input_card.dart';
import '../../widgets/result_modal.dart';
import '../../widgets/unit_chip.dart';

class ScaleneScreen extends StatefulWidget {
  final HistoryRecord? initialRecord;
  const ScaleneScreen({Key? key, this.initialRecord}) : super(key: key);

  @override
  State<ScaleneScreen> createState() => _ScaleneScreenState();
}

class _ScaleneScreenState extends State<ScaleneScreen> {
  // Length
  final TextEditingController _l1Controller = TextEditingController();
  final TextEditingController _l1InchController = TextEditingController();
  final TextEditingController _l2Controller = TextEditingController();
  final TextEditingController _l2InchController = TextEditingController();
  LinearUnit _lengthUnit = LinearUnit.foot;

  // Width
  final TextEditingController _w1Controller = TextEditingController();
  final TextEditingController _w1InchController = TextEditingController();
  final TextEditingController _w2Controller = TextEditingController();
  final TextEditingController _w2InchController = TextEditingController();
  LinearUnit _widthUnit = LinearUnit.foot;

  final CalculationService _calc = CalculationService();
  final HistoryService _history = HistoryService();

  @override
  void initState() {
    super.initState();
    if (widget.initialRecord != null) {
      final data = widget.initialRecord!.inputData;
      if (data != null) {
        _l1Controller.text = data['l1']?.toString() ?? '';
        _l1InchController.text = data['l1In']?.toString() ?? '';
        _l2Controller.text = data['l2']?.toString() ?? '';
        _l2InchController.text = data['l2In']?.toString() ?? '';
        if (data['lengthUnit'] != null) {
          _lengthUnit = LinearUnit.values.firstWhere(
            (u) => u.name == data['lengthUnit'],
            orElse: () => LinearUnit.foot,
          );
        }
        _w1Controller.text = data['w1']?.toString() ?? '';
        _w1InchController.text = data['w1In']?.toString() ?? '';
        _w2Controller.text = data['w2']?.toString() ?? '';
        _w2InchController.text = data['w2In']?.toString() ?? '';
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
    _l1Controller.dispose();
    _l1InchController.dispose();
    _l2Controller.dispose();
    _l2InchController.dispose();
    _w1Controller.dispose();
    _w1InchController.dispose();
    _w2Controller.dispose();
    _w2InchController.dispose();
    super.dispose();
  }

  void _calculate({bool saveToHistory = true}) {
    final l10n = context.l10n;

    final l1 = double.tryParse(_l1Controller.text.trim()) ?? 0.0;
    final l1In = double.tryParse(_l1InchController.text.trim()) ?? 0.0;
    final l2 = double.tryParse(_l2Controller.text.trim()) ?? 0.0;
    final l2In = double.tryParse(_l2InchController.text.trim()) ?? 0.0;

    final w1 = double.tryParse(_w1Controller.text.trim()) ?? 0.0;
    final w1In = double.tryParse(_w1InchController.text.trim()) ?? 0.0;
    final w2 = double.tryParse(_w2Controller.text.trim()) ?? 0.0;
    final w2In = double.tryParse(_w2InchController.text.trim()) ?? 0.0;

    final l1Feet = _calc.parseLengthToFeet(
      primaryValue: l1,
      inches: l1In,
      unit: _lengthUnit,
    );
    final l2Feet = _calc.parseLengthToFeet(
      primaryValue: l2,
      inches: l2In,
      unit: _lengthUnit,
    );
    final w1Feet = _calc.parseLengthToFeet(
      primaryValue: w1,
      inches: w1In,
      unit: _widthUnit,
    );
    final w2Feet = _calc.parseLengthToFeet(
      primaryValue: w2,
      inches: w2In,
      unit: _widthUnit,
    );

    // Every side must be a finite, positive length. The old paired `&&` guard
    // let a negative value through, which was then silently replaced by its
    // counterpart while the history details still used the rejected number.
    if (!l1Feet.isFinite ||
        !l2Feet.isFinite ||
        !w1Feet.isFinite ||
        !w2Feet.isFinite ||
        l1Feet <= 0 ||
        l2Feet <= 0 ||
        w1Feet <= 0 ||
        w2Feet <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.please_enter_valid_lengths_widths)),
      );
      return;
    }

    final result = _calc.calculateScaleneArea(
      length1Feet: l1Feet,
      length2Feet: l2Feet,
      width1Feet: w1Feet,
      width2Feet: w2Feet,
      l10n: l10n,
    );

    if (saveToHistory) {
      _history.addRecord(
        HistoryRecord(
          id: HistoryRecord.generateId(),
          title: l10n.history_title_scalene_plot,
          category: 'Amount of Land',
          screenType: 'scalene',
          inputData: {
            'l1': _l1Controller.text.trim(),
            'l1In': _l1InchController.text.trim(),
            'l2': _l2Controller.text.trim(),
            'l2In': _l2InchController.text.trim(),
            'lengthUnit': _lengthUnit.name,
            'w1': _w1Controller.text.trim(),
            'w1In': _w1InchController.text.trim(),
            'w2': _w2Controller.text.trim(),
            'w2In': _w2InchController.text.trim(),
            'widthUnit': _widthUnit.name,
          },
          inputsDescription:
              '${l10n.history_abbr_l1}: $l1, '
              '${l10n.history_abbr_l2}: $l2, '
              '${l10n.history_abbr_w1}: $w1, '
              '${l10n.history_abbr_w2}: $w2',
          resultPrimary: '${result.sqFeet.toStringAsFixed(2)} sq ft',
          details: {
            '${l10n.detail_avg_length}':
                '${((l1Feet + l2Feet) / 2).toStringAsFixed(2)} ft',
            '${l10n.detail_avg_width}':
                '${((w1Feet + w2Feet) / 2).toStringAsFixed(2)} ft',
            'Shotok': result.getValue(LandUnit.shotok).toStringAsFixed(3),
          },
          timestamp: DateTime.now(),
        ),
      );
    }

    ResultModal.showAreaResult(
      context: context,
      title: l10n.result_title_scalene_land_area,
      result: result,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.scalene),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          AppActionButton(
            icon: Icons.refresh,
            tooltip: l10n.reset,
            margin: const EdgeInsets.only(right: 16),
            onTap: () {
              setState(() {
                _l1Controller.clear();
                _l1InchController.clear();
                _l2Controller.clear();
                _l2InchController.clear();
                _w1Controller.clear();
                _w1InchController.clear();
                _w2Controller.clear();
                _w2InchController.clear();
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
              InputCard(
                title: l10n.length,
                children: _buildFields(
                  context: context,
                  unit: _lengthUnit,
                  firstController: _l1Controller,
                  firstInchController: _l1InchController,
                  secondController: _l2Controller,
                  secondInchController: _l2InchController,
                  firstFootHint: l10n.first_length_foot,
                  secondFootHint: l10n.second_length_foot,
                  firstUnitHint: l10n.first_length_unit,
                  secondUnitHint: l10n.second_length_unit,
                  onUnitSelected: (unit) {
                    if (unit != LinearUnit.foot) {
                      _l1InchController.clear();
                      _l2InchController.clear();
                    }
                    setState(() => _lengthUnit = unit);
                  },
                ),
              ),
              InputCard(
                title: l10n.width,
                children: _buildFields(
                  context: context,
                  unit: _widthUnit,
                  firstController: _w1Controller,
                  firstInchController: _w1InchController,
                  secondController: _w2Controller,
                  secondInchController: _w2InchController,
                  firstFootHint: l10n.first_width_foot,
                  secondFootHint: l10n.second_width_foot,
                  firstUnitHint: l10n.first_width_unit,
                  secondUnitHint: l10n.second_width_unit,
                  onUnitSelected: (unit) {
                    if (unit != LinearUnit.foot) {
                      _w1InchController.clear();
                      _w2InchController.clear();
                    }
                    setState(() => _widthUnit = unit);
                  },
                ),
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

  /// Two value fields (with optional inch fields when measuring in feet)
  /// followed by the unit selector.
  List<Widget> _buildFields({
    required BuildContext context,
    required LinearUnit unit,
    required TextEditingController firstController,
    required TextEditingController firstInchController,
    required TextEditingController secondController,
    required TextEditingController secondInchController,
    required String firstFootHint,
    required String secondFootHint,
    required String Function(String) firstUnitHint,
    required String Function(String) secondUnitHint,
    required ValueChanged<LinearUnit> onUnitSelected,
  }) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final fieldStyle = TextStyle(color: colorScheme.onSurface, fontSize: 15);

    Widget field(TextEditingController controller, String hint) {
      return Expanded(
        flex: 5,
        child: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: fieldStyle,
          decoration: appInputDecoration(context, hintText: hint),
        ),
      );
    }

    final isFeet = unit == LinearUnit.foot;

    return [
      if (isFeet) ...[
        Row(
          children: [
            field(firstController, firstFootHint),
            const SizedBox(width: 10),
            field(firstInchController, l10n.inch_if_any),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            field(secondController, secondFootHint),
            const SizedBox(width: 10),
            field(secondInchController, l10n.inch_if_any),
          ],
        ),
      ] else ...[
        TextField(
          controller: firstController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: fieldStyle,
          decoration: appInputDecoration(
            context,
            hintText: firstUnitHint(unit.localizedName(l10n)),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: secondController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: fieldStyle,
          decoration: appInputDecoration(
            context,
            hintText: secondUnitHint(unit.localizedName(l10n)),
          ),
        ),
      ],
      const SizedBox(height: 14),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: LinearUnit.values.map((option) {
          return UnitChip(
            label: option.localizedName(l10n),
            isSelected: option == unit,
            onTap: () => onUnitSelected(option),
          );
        }).toList(),
      ),
    ];
  }
}
