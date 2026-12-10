import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../l10n/app_localizations_bn.dart';
import '../l10n/app_localizations_en.dart';

/// Supported language model for language picker
class AppLanguageOption {
  final String code;
  final String englishName;
  final String nativeName;

  const AppLanguageOption({
    required this.code,
    required this.englishName,
    required this.nativeName,
  });

  String get displayName {
    if (code != 'default') return nativeName;
    final l10n = LocaleController().isBangla
        ? AppLocalizationsBn()
        : AppLocalizationsEn();
    return l10n.lang_default;
  }
}

/// Modern controller for app locale management
class LocaleController extends ChangeNotifier {
  static final LocaleController _instance = LocaleController._internal();
  factory LocaleController() => _instance;
  LocaleController._internal();

  static const String _prefKey = 'app_language';

  /// Supported locales in the app
  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('bn'),
  ];

  /// Supported language options for picker/UI (Only 2 options: Default, Bangla)
  static const List<AppLanguageOption> supportedLanguages = [
    AppLanguageOption(
      code: 'default',
      englishName: 'Default',
      nativeName: 'ডিফল্ট',
    ),
    AppLanguageOption(
      code: 'bn',
      englishName: 'Bangla',
      nativeName: 'বাংলা',
    ),
  ];

  String _languageCode = 'default';
  Locale? _locale;

  /// Returns null for system default (so Flutter uses system locale), or explicit Locale('bn')
  Locale? get locale => _locale;

  String get languageCode => _languageCode;

  /// Effective active locale (resolves 'default' to platform dispatcher locale)
  Locale get effectiveLocale {
    if (_locale != null) return _locale!;
    final platformLocale = PlatformDispatcher.instance.locale;
    final isSupported = supportedLocales.any(
      (l) => l.languageCode == platformLocale.languageCode,
    );
    return isSupported ? platformLocale : const Locale('en');
  }

  bool get isBangla => effectiveLocale.languageCode == 'bn';
  bool get isEnglish => effectiveLocale.languageCode == 'en';
  bool get isDefault => _languageCode == 'default';

  String get currentLanguageDisplayName {
    switch (_languageCode) {
      case 'bn':
        return AppLocalizationsBn().language_bn;
      case 'default':
      default:
        final l10n = isBangla ? AppLocalizationsBn() : AppLocalizationsEn();
        return l10n.default_language_display;
    }
  }

  Future<void> loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLang = prefs.getString(_prefKey) ?? 'default';
      // Normalize to only supported options: 'bn' or 'default'
      final normalized = savedLang == 'bn' ? 'bn' : 'default';
      _languageCode = normalized;
      _locale = normalized == 'default' ? null : const Locale('bn');
      notifyListeners();
    } catch (_) {}
  }

  /// Cross-platform Flutter equivalent of AppCompatDelegate.setApplicationLocales(locales).
  /// Dynamically updates the app-level locale across all platforms (Android, iOS, Web, Desktop),
  /// persists user selection, and notifies MaterialApp to rebuild all active screens immediately.
  Future<void> setApplicationLocales(String code) async {
    await setLocale(code);
  }

  Future<void> setLocale(String code) async {
    final targetCode = (code == 'bn') ? 'bn' : 'default';
    if (_languageCode == targetCode &&
        _locale == (targetCode == 'default' ? null : const Locale('bn'))) {
      return;
    }

    _languageCode = targetCode;
    _locale = targetCode == 'default' ? null : const Locale('bn');
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefKey, targetCode);
    } catch (_) {}
  }

  /// Converts English numbers (0-9) to Bengali numbers (০-৯) if current language is Bangla.
  String formatNumber(dynamic value) {
    final str = value.toString();
    if (!isBangla) return str;
    const enDigits = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const bnDigits = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
    var result = str;
    for (int i = 0; i < 10; i++) {
      result = result.replaceAll(enDigits[i], bnDigits[i]);
    }
    return result;
  }
}
