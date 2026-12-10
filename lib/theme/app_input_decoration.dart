import 'package:material_ui/material_ui.dart';

/// Shared text field decoration for the measurement inputs and search bar.
InputDecoration appInputDecoration(
  BuildContext context, {
  required String hintText,
  double borderRadius = 12,
  double horizontalPadding = 14,
  double hintFontSize = 13,
}) {
  final colorScheme = Theme.of(context).colorScheme;

  OutlineInputBorder border({double width = 1, Color? color}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius),
      borderSide: BorderSide(
        color: color ?? colorScheme.outlineVariant,
        width: width,
      ),
    );
  }

  return InputDecoration(
    hintText: hintText,
    hintStyle: TextStyle(
      color: colorScheme.onSurfaceVariant,
      fontSize: hintFontSize,
    ),
    filled: true,
    fillColor: colorScheme.surfaceContainerHighest,
    contentPadding: EdgeInsets.symmetric(
      horizontal: horizontalPadding,
      vertical: 12,
    ),
    border: border(),
    enabledBorder: border(),
    focusedBorder: border(color: colorScheme.primary, width: 1.5),
  );
}
