import 'package:material_ui/material_ui.dart';

class CalculateButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Widget? icon;

  const CalculateButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final textStyle = textTheme.titleMedium?.copyWith(
          color: colorScheme.onPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        ) ??
        TextStyle(
          color: colorScheme.onPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        );

    final buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      elevation: 6,
      shadowColor: colorScheme.shadow.withValues(alpha: 0.35),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    );

    return Container(
      width: double.infinity,
      height: 50,
      margin: const EdgeInsets.only(top: 8, bottom: 20),
      child: icon != null
          ? ElevatedButton.icon(
              style: buttonStyle,
              onPressed: onPressed,
              icon: IconTheme(
                data: IconThemeData(color: colorScheme.onPrimary),
                child: icon!,
              ),
              label: Text(label, style: textStyle),
            )
          : ElevatedButton(
              style: buttonStyle,
              onPressed: onPressed,
              child: Text(label, style: textStyle),
            ),
    );
  }
}
