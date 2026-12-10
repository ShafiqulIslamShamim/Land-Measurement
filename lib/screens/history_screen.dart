import 'package:material_ui/material_ui.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n_ext.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../models/history_record.dart';
import '../services/history_service.dart';
import '../widgets/app_action_button.dart';
import 'amount_of_land/circular_screen.dart';
import 'amount_of_land/height_based_screen.dart';
import 'amount_of_land/rectangular_screen.dart';
import 'amount_of_land/scalene_screen.dart';
import 'amount_of_land/side_based_screen.dart';
import 'amount_of_land/square_screen.dart';
import 'conversion/land_area_conversion_screen.dart';
import 'conversion/linear_units_conversion_screen.dart';
import 'side_calculation/circular_side_screen.dart';
import 'side_calculation/quadrilateral_side_screen.dart';
import 'side_calculation/triangular_side_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final HistoryService _history = HistoryService();
  String _selectedFilter = 'All';

  void _openRecordScreen(BuildContext context, HistoryRecord item) {
    final screen = _screenFor(item);
    if (screen == null) return;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  Widget? _screenFor(HistoryRecord item) {
    return switch (item.effectiveScreenType) {
      'rectangular' => RectangularScreen(initialRecord: item),
      'square' => SquareScreen(initialRecord: item),
      'scalene' => ScaleneScreen(initialRecord: item),
      'circular_area' => CircularScreen(initialRecord: item),
      'side_based_triangle' => SideBasedScreen(initialRecord: item),
      'height_based_triangle' => HeightBasedScreen(initialRecord: item),
      'land_area_conversion' => LandAreaConversionScreen(initialRecord: item),
      'linear_units_conversion' =>
        LinearUnitsConversionScreen(initialRecord: item),
      'quadrilateral_side' => QuadrilateralSideScreen(initialRecord: item),
      'circular_side' => CircularSideScreen(initialRecord: item),
      'triangular_side' => TriangularSideScreen(initialRecord: item),
      _ => null,
    };
  }

  @override
  void initState() {
    super.initState();
    _history.addListener(_onHistoryChanged);
  }

  @override
  void dispose() {
    _history.removeListener(_onHistoryChanged);
    super.dispose();
  }

  void _onHistoryChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final allRecords = _history.records;
    final filtered = _selectedFilter == 'All'
        ? allRecords
        : allRecords.where((r) => r.category == _selectedFilter).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.calculation_history,
          style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.w700),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorScheme.primary),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (allRecords.isNotEmpty)
            AppActionButton(
              icon: Icons.delete_sweep_outlined,
              tooltip: l10n.clear_history,
              margin: const EdgeInsets.only(right: 16),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    backgroundColor: colorScheme.surfaceContainer,
                    title: Text(l10n.clear_all_history_title, style: TextStyle(color: colorScheme.primary)),
                    content: Text(
                      l10n.clear_all_history_confirm,
                      style: TextStyle(color: colorScheme.onSurfaceVariant),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: Text(l10n.cancel, style: TextStyle(color: colorScheme.outline)),
                      ),
                      TextButton(
                        onPressed: () {
                          _history.clearHistory();
                          Navigator.pop(ctx);
                        },
                        child: Text(l10n.clear, style: TextStyle(color: colorScheme.error)),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: ['All', 'Amount of Land', 'Conversion', 'Side Calculation'].map((filter) {
                  final isSelected = filter == _selectedFilter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(_filterLabel(filter, l10n)),
                      selected: isSelected,
                      selectedColor: colorScheme.primaryContainer,
                      backgroundColor: colorScheme.surfaceContainerHigh,
                      labelStyle: TextStyle(
                        color: isSelected ? colorScheme.onPrimaryContainer : colorScheme.onSurfaceVariant,
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        fontSize: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: isSelected ? BorderSide.none : BorderSide(color: colorScheme.outlineVariant),
                      ),
                      onSelected: (val) {
                        if (val) setState(() => _selectedFilter = filter);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            Divider(color: colorScheme.outlineVariant, height: 1),
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.history, size: 54, color: colorScheme.outline),
                          const SizedBox(height: 12),
                          Text(
                            l10n.no_calculations_recorded,
                            style: TextStyle(color: colorScheme.outline, fontSize: 15),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        return _HistoryCard(
                          item: item,
                          onTap: () => _openRecordScreen(context, item),
                          onDelete: () => _history.deleteRecord(item.id),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

String _filterLabel(String value, AppLocalizations l10n) {
  switch (value) {
    case 'All':
      return l10n.filter_all;
    case 'Amount of Land':
      return l10n.filter_amount_of_land;
    case 'Conversion':
      return l10n.filter_conversion;
    case 'Side Calculation':
      return l10n.filter_side_calculation;
    default:
      return value;
  }
}

final DateFormat _historyDateFormat = DateFormat('MMM dd, yyyy  hh:mm a');

/// One row in the history list.
class _HistoryCard extends StatelessWidget {
  final HistoryRecord item;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _HistoryCard({
    required this.item,
    required this.onTap,
    required this.onDelete,
  });

  void _copy(BuildContext context) {
    final l10n = context.l10n;
    Clipboard.setData(
      ClipboardData(
        text: '${item.title}\n'
            '${l10n.inputs_label} ${item.inputsDescription}\n'
            '${l10n.result}: ${item.resultPrimary}',
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.copied_calculation)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 2,
      shadowColor: colorScheme.shadow.withValues(alpha: 0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide.none,
      ),
      color: colorScheme.surfaceContainer,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      _filterLabel(item.category, l10n),
                      style: TextStyle(
                        color: colorScheme.primary,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        _historyDateFormat.format(item.timestamp),
                        style: TextStyle(
                          color: colorScheme.outline,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right,
                        size: 14,
                        color: colorScheme.outline,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                item.title,
                style: TextStyle(
                  color: colorScheme.onSurface,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.inputsDescription,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.resultPrimary,
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => _copy(context),
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            Icons.copy,
                            size: 16,
                            color: colorScheme.outline,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: onDelete,
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            Icons.delete_outline,
                            size: 16,
                            color: colorScheme.error,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
