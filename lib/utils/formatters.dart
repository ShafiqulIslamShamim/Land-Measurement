import '../controllers/locale_controller.dart';
import '../l10n/app_localizations.dart';
import '../l10n/app_localizations_bn.dart';
import '../l10n/app_localizations_en.dart';

/// Decimal places used for every formatted measurement.
const int kNumberDecimalPlaces = 3;

/// Formats [value] for display.
///
/// Whole numbers are shown without a decimal part, other values are rounded to
/// [kNumberDecimalPlaces] with trailing zeros trimmed, and non-finite results
/// (overflow / invalid geometry) produce a localized error message.
String formatNumber(double value, {AppLocalizations? l10n}) {
  if (value == 0) return '0';
  if (value.isInfinite || value.isNaN) {
    final localized = l10n ??
        (LocaleController().isBangla
            ? AppLocalizationsBn()
            : AppLocalizationsEn());
    return localized.number_error;
  }
  if (value % 1 == 0) return value.toInt().toString();
  return value
      .toStringAsFixed(kNumberDecimalPlaces)
      .replaceAll(RegExp(r'([.]*0+)(?!.*\d)'), '');
}
