import 'package:material_ui/material_ui.dart';

import '../../controllers/locale_controller.dart';
import '../../l10n/l10n_ext.dart';

/// Shows the language picker dialog.
///
/// [onLanguageChanged] is called after a new language has been selected so the
/// caller can refresh anything that displays the current language.
Future<void> showLanguageDialog({
  required BuildContext context,
  required LocaleController localeController,
  required VoidCallback onLanguageChanged,
}) {
  final l10n = context.l10n;
  final colorScheme = Theme.of(context).colorScheme;

  return showDialog(
    context: context,
    builder: (dialogContext) {
      final currentCode = localeController.languageCode;

      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: colorScheme.surfaceContainerLow,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.translate_rounded,
                  color: colorScheme.primary,
                  size: 28,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.select_language,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.select_language_sub,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              for (final option in LocaleController.supportedLanguages)
                _LanguageOption(
                  title: option.code == 'default'
                      ? l10n.lang_default
                      : l10n.lang_bangla,
                  code: option.code,
                  selectedCode: currentCode,
                  colorScheme: colorScheme,
                  onSelected: () {
                    localeController.setApplicationLocales(option.code);
                    onLanguageChanged();
                    Navigator.pop(dialogContext);
                  },
                ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(l10n.close),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _LanguageOption extends StatelessWidget {
  final String title;
  final String code;
  final String selectedCode;
  final ColorScheme colorScheme;
  final VoidCallback onSelected;

  const _LanguageOption({
    required this.title,
    required this.code,
    required this.selectedCode,
    required this.colorScheme,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedCode == code;

    return InkWell(
      onTap: onSelected,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primaryContainer.withValues(alpha: 0.5)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: isSelected
              ? Border.all(color: colorScheme.primary.withValues(alpha: 0.4))
              : null,
        ),
        child: Row(
          children: [
            Radio<String>(
              value: code,
              groupValue: selectedCode,
              activeColor: colorScheme.primary,
              onChanged: (value) {
                if (value != null) {
                  onSelected();
                }
              },
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected
                      ? colorScheme.primary
                      : colorScheme.onSurface,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_rounded,
                color: colorScheme.primary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
