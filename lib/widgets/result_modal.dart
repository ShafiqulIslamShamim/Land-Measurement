import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/l10n_ext.dart';
import '../models/units.dart';
import '../services/calculation_service.dart';
import '../services/share_service.dart';
import '../utils/formatters.dart';

class ResultModal {
  static String _localizedExtraLabel(String key, AppLocalizations l10n) {
    switch (key) {
      case 'Diameter':
        return l10n.diameter;
      case 'Circumference':
        return l10n.circumference;
      default:
        return key;
    }
  }

  static void _copyToClipboard(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.copied_value(text)),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  /// Shared bottom-sheet chrome: drag handle, title row and scrollable body.
  static void _showSheet({
    required BuildContext context,
    required String title,
    required List<Widget> Function(BuildContext sheetContext) contentBuilder,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        final colorScheme = Theme.of(sheetContext).colorScheme;

        return Container(
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border(
              top: BorderSide(color: colorScheme.outlineVariant, width: 1.5),
            ),
          ),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: colorScheme.outlineVariant,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: colorScheme.primary,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.close,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        onPressed: () => Navigator.pop(sheetContext),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...contentBuilder(sheetContext),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static Widget _highlightCard({
    required BuildContext context,
    required List<Widget> children,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.primary, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  static Widget _formulaCard(
    BuildContext context, {
    required String heading,
    required String description,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: TextStyle(
              color: colorScheme.primary,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: TextStyle(
              color: colorScheme.onSurfaceVariant,
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _sectionLabel(BuildContext context, String text) {
    return Text(
      text,
      style: TextStyle(
        color: Theme.of(context).colorScheme.primary,
        fontSize: 15,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  static Widget _copyButton(BuildContext context, String text) {
    return InkWell(
      onTap: () => _copyToClipboard(context, text),
      child: Icon(
        Icons.copy,
        size: 16,
        color: Theme.of(context).colorScheme.outline,
      ),
    );
  }

  static Widget _landUnitRow(
    BuildContext context,
    AppLocalizations l10n,
    LandUnit unit,
    double value,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final formatted = formatNumber(value);
    final name = unit.localizedName(l10n);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colorScheme.outlineVariant, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: TextStyle(
              color: colorScheme.onSurfaceVariant,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          Row(
            children: [
              Text(
                formatted,
                style: TextStyle(
                  color: colorScheme.onSurface,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              _copyButton(context, '$formatted $name'),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _linearUnitRow(
    BuildContext context,
    AppLocalizations l10n,
    LinearUnit unit,
    double value,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final formatted = formatNumber(value);
    final name = unit.localizedName(l10n);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colorScheme.outlineVariant, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: TextStyle(
              color: colorScheme.onSurfaceVariant,
              fontSize: 14,
            ),
          ),
          Row(
            children: [
              Text(
                '$formatted ${unit.symbol}',
                style: TextStyle(
                  color: colorScheme.onSurface,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              _copyButton(context, '$formatted $name'),
            ],
          ),
        ],
      ),
    );
  }

  /// Share / export button pair shown at the bottom of every result sheet.
  static Widget _shareButtons({
    required BuildContext context,
    required String title,
    required String Function() buildContent,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: colorScheme.primary, width: 1.2),
              foregroundColor: colorScheme.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            icon: const Icon(Icons.share, size: 18),
            label: Text(
              l10n.share_as_text,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            onPressed: () {
              ShareService.shareAsText(
                context: context,
                title: title,
                content: buildContent(),
              );
            },
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: colorScheme.surfaceContainerHigh,
              foregroundColor: colorScheme.primary,
              side: BorderSide(color: colorScheme.primary, width: 1.2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            icon: const Icon(Icons.description_outlined, size: 18),
            label: Text(
              l10n.share_as_txt_file,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            onPressed: () {
              ShareService.shareAsTxtFile(
                context: context,
                title: title,
                content: buildContent(),
              );
            },
          ),
        ),
      ],
    );
  }

  static void showAreaResult({
    required BuildContext context,
    required String title,
    required AreaCalculationResult result,
    LandUnit preferredUnit = LandUnit.shotok,
  }) {
    final l10n = context.l10n;

    _showSheet(
      context: context,
      title: title,
      contentBuilder: (sheetContext) {
        final colorScheme = Theme.of(sheetContext).colorScheme;
        final primaryValue = formatNumber(
          result.getValue(preferredUnit),
        );
        final primaryName = preferredUnit.localizedName(l10n);

        return [
          _highlightCard(
            context: sheetContext,
            children: [
              Text(
                l10n.total_area_with_unit(primaryName),
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    primaryValue,
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    primaryName,
                    style: TextStyle(
                      color: colorScheme.onSurface,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _copyButton(sheetContext, '$primaryValue $primaryName'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          _formulaCard(
            sheetContext,
            heading: l10n.formula_and_steps,
            description: result.formulaDescription,
          ),
          const SizedBox(height: 16),
          _sectionLabel(sheetContext, l10n.other_land_units_equivalent),
          const SizedBox(height: 10),
          ...LandUnit.values
              .where((unit) => unit != preferredUnit)
              .map(
                (unit) => _landUnitRow(
                  sheetContext,
                  l10n,
                  unit,
                  result.getValue(unit),
                ),
              ),
          const SizedBox(height: 16),
          _shareButtons(
            context: sheetContext,
            title: title,
            buildContent: () => _formatAreaShareText(
              title,
              result,
              preferredUnit,
              l10n,
            ),
          ),
        ];
      },
    );
  }

  static void showLandAreaConversionResult({
    required BuildContext context,
    required AreaCalculationResult result,
    required LandUnit fromUnit,
    required double fromAmount,
  }) {
    final l10n = context.l10n;
    final title = l10n.land_area_conversion_title;
    final otherUnits = LandUnit.values.where((u) => u != fromUnit).toList();

    _showSheet(
      context: context,
      title: title,
      contentBuilder: (sheetContext) {
        final colorScheme = Theme.of(sheetContext).colorScheme;
        final fromValue = formatNumber(fromAmount);
        final fromName = fromUnit.localizedName(l10n);

        return [
          _highlightCard(
            context: sheetContext,
            children: [
              Text(
                l10n.converted_from,
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    fromValue,
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    fromName,
                    style: TextStyle(
                      color: colorScheme.onSurface,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _copyButton(sheetContext, '$fromValue $fromName'),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                l10n.converted_into_other_units(otherUnits.length),
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _formulaCard(
            sheetContext,
            heading: l10n.formula_and_calculation,
            description: result.formulaDescription,
          ),
          const SizedBox(height: 16),
          _sectionLabel(sheetContext, l10n.converted_land_units),
          const SizedBox(height: 10),
          ...otherUnits.map(
            (unit) => _landUnitRow(
              sheetContext,
              l10n,
              unit,
              result.getValue(unit),
            ),
          ),
          const SizedBox(height: 16),
          _shareButtons(
            context: sheetContext,
            title: title,
            buildContent: () => _formatLandAreaConversionShareText(
              fromAmount,
              fromUnit,
              result,
              otherUnits,
              l10n,
            ),
          ),
        ];
      },
    );
  }

  static void showSideResult({
    required BuildContext context,
    required String title,
    required SideCalculationResult result,
  }) {
    final l10n = context.l10n;
    final feetAndInches =
        '${result.feetPart} ${l10n.unit_foot} '
        '${formatNumber(result.inchPart)} ${l10n.unit_inch}';

    _showSheet(
      context: context,
      title: title,
      contentBuilder: (sheetContext) {
        final colorScheme = Theme.of(sheetContext).colorScheme;

        return [
          _highlightCard(
            context: sheetContext,
            children: [
              Text(
                result.label,
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    feetAndInches,
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _copyButton(sheetContext, feetAndInches),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                l10n.total_feet_value(
                  formatNumber(result.missingLengthFeet),
                ),
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          if (result.extraDimensions != null) ...[
            const SizedBox(height: 12),
            ...result.extraDimensions!.entries.map((entry) {
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: colorScheme.outlineVariant,
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _localizedExtraLabel(entry.key, l10n),
                      style: TextStyle(
                        color: colorScheme.onSurfaceVariant,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      entry.value,
                      style: TextStyle(
                        color: colorScheme.onSurface,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
          const SizedBox(height: 14),
          _formulaCard(
            sheetContext,
            heading: l10n.formula_and_calculation,
            description: result.formulaDescription,
          ),
          const SizedBox(height: 16),
          _sectionLabel(sheetContext, l10n.in_other_units),
          const SizedBox(height: 10),
          ...LinearUnit.values
              .where((unit) => unit != LinearUnit.foot)
              .map(
                (unit) => _linearUnitRow(
                  sheetContext,
                  l10n,
                  unit,
                  result.valuesByUnit[unit] ?? 0.0,
                ),
              ),
          const SizedBox(height: 16),
          _shareButtons(
            context: sheetContext,
            title: title,
            buildContent: () => _formatSideShareText(
              title,
              result,
              l10n,
            ),
          ),
        ];
      },
    );
  }

  static void showLinearConversionResult({
    required BuildContext context,
    required LinearConversionResult result,
  }) {
    final l10n = context.l10n;
    final title = l10n.linear_units_conversion;
    final feetAndInches =
        '${result.feetPart} ${l10n.unit_foot} '
        '${formatNumber(result.inchPart)} ${l10n.unit_inch}';

    _showSheet(
      context: context,
      title: title,
      contentBuilder: (sheetContext) {
        final colorScheme = Theme.of(sheetContext).colorScheme;

        return [
          _highlightCard(
            context: sheetContext,
            children: [
              Text(
                l10n.converted_length,
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    feetAndInches,
                    style: TextStyle(
                      color: colorScheme.primary,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _copyButton(sheetContext, feetAndInches),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                l10n.feet_total_value(formatNumber(result.totalFeet)),
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _sectionLabel(sheetContext, l10n.in_other_linear_units),
          const SizedBox(height: 10),
          ...LinearUnit.values
              .where((unit) => unit != LinearUnit.foot)
              .map(
                (unit) => _linearUnitRow(
                  sheetContext,
                  l10n,
                  unit,
                  result.valuesByUnit[unit] ?? 0.0,
                ),
              ),
          const SizedBox(height: 16),
          _shareButtons(
            context: sheetContext,
            title: title,
            buildContent: () => _formatLinearShareText(
              result,
              l10n,
            ),
          ),
        ];
      },
    );
  }

  static String _formatAreaShareText(
    String title,
    AreaCalculationResult result,
    LandUnit preferredUnit,
    AppLocalizations l10n,
  ) {
    final buffer = StringBuffer();
    buffer.writeln('========================================');
    buffer.writeln(l10n.share_title_result(title));
    buffer.writeln('========================================');
    buffer.writeln(
      '${l10n.total_area_with_unit(preferredUnit.localizedName(l10n))}: '
      '${formatNumber(result.getValue(preferredUnit))} '
      '${preferredUnit.symbol}',
    );
    buffer.writeln(l10n.total_square_feet(formatNumber(result.sqFeet)));
    buffer.writeln('');
    buffer.writeln('${l10n.formula_and_calculation}:');
    buffer.writeln(result.formulaDescription);
    buffer.writeln('');
    buffer.writeln(l10n.equivalent_in_other_land_units);
    for (final unit in LandUnit.values.where((u) => u != preferredUnit)) {
      buffer.writeln(
        '• ${unit.localizedName(l10n)}: '
        '${formatNumber(result.getValue(unit))} ${unit.symbol}',
      );
    }
    buffer.writeln('');
    buffer.writeln(l10n.calculated_with_app);
    return buffer.toString();
  }

  static String _formatSideShareText(
    String title,
    SideCalculationResult result,
    AppLocalizations l10n,
  ) {
    final buffer = StringBuffer();
    buffer.writeln('========================================');
    buffer.writeln(l10n.share_title_result(title));
    buffer.writeln('========================================');
    buffer.writeln(
      '${result.label}: ${result.feetPart} ${l10n.unit_foot} '
      '${formatNumber(result.inchPart)} ${l10n.unit_inch}',
    );
    buffer.writeln(
      l10n.total_feet_line(formatNumber(result.missingLengthFeet)),
    );
    if (result.extraDimensions != null) {
      for (final entry in result.extraDimensions!.entries) {
        buffer.writeln('${_localizedExtraLabel(entry.key, l10n)}: ${entry.value}');
      }
    }
    buffer.writeln('');
    buffer.writeln('${l10n.formula_and_calculation}:');
    buffer.writeln(result.formulaDescription);
    buffer.writeln('');
    buffer.writeln('${l10n.in_other_units}:');
    for (final unit in LinearUnit.values.where((u) => u != LinearUnit.foot)) {
      final val = result.valuesByUnit[unit] ?? 0.0;
      buffer.writeln(
        '• ${unit.localizedName(l10n)}: '
        '${formatNumber(val)} ${unit.symbol}',
      );
    }
    buffer.writeln('');
    buffer.writeln(l10n.calculated_with_app);
    return buffer.toString();
  }

  static String _formatLinearShareText(
    LinearConversionResult result,
    AppLocalizations l10n,
  ) {
    final buffer = StringBuffer();
    buffer.writeln('========================================');
    buffer.writeln(l10n.linear_conversion_result);
    buffer.writeln('========================================');
    buffer.writeln(
      '${l10n.converted_length}: ${result.feetPart} ${l10n.unit_foot} '
      '${formatNumber(result.inchPart)} ${l10n.unit_inch}',
    );
    buffer.writeln(
      l10n.total_feet_line(formatNumber(result.totalFeet)),
    );
    buffer.writeln('');
    buffer.writeln('${l10n.in_other_linear_units}:');
    for (final unit in LinearUnit.values.where((u) => u != LinearUnit.foot)) {
      final val = result.valuesByUnit[unit] ?? 0.0;
      buffer.writeln(
        '• ${unit.localizedName(l10n)}: '
        '${formatNumber(val)} ${unit.symbol}',
      );
    }
    buffer.writeln('');
    buffer.writeln(l10n.calculated_with_app);
    return buffer.toString();
  }

  static String _formatLandAreaConversionShareText(
    double fromAmount,
    LandUnit fromUnit,
    AreaCalculationResult result,
    List<LandUnit> convertedUnits,
    AppLocalizations l10n,
  ) {
    final buffer = StringBuffer();
    buffer.writeln('========================================');
    buffer.writeln(l10n.share_title_result(l10n.land_area_conversion_title));
    buffer.writeln('========================================');
    buffer.writeln(
      l10n.from_label(
        '${formatNumber(fromAmount)} ${fromUnit.localizedName(l10n)}',
      ),
    );
    buffer.writeln(l10n.base_area(formatNumber(result.sqFeet)));
    buffer.writeln('');
    buffer.writeln('${l10n.formula_and_calculation}:');
    buffer.writeln(result.formulaDescription);
    buffer.writeln('');
    buffer.writeln(l10n.converted_to_other_land_units);
    for (final unit in convertedUnits) {
      buffer.writeln(
        '• ${unit.localizedName(l10n)}: '
        '${formatNumber(result.getValue(unit))} ${unit.symbol}',
      );
    }
    buffer.writeln('');
    buffer.writeln(l10n.calculated_with_app);
    return buffer.toString();
  }
}
