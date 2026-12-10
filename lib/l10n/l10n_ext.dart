import 'package:material_ui/material_ui.dart';

import 'app_localizations.dart';
import 'app_localizations_en.dart';

/// Convenience access to the active [AppLocalizations].
///
/// Falls back to English when no localizations delegate is available, which is
/// the behaviour every screen previously implemented by hand.
extension AppLocalizationsContext on BuildContext {
  AppLocalizations get l10n =>
      AppLocalizations.of(this) ?? AppLocalizationsEn();
}
