import 'package:material_ui/material_ui.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../controllers/locale_controller.dart';
import '../controllers/theme_controller.dart';
import '../l10n/l10n_ext.dart';
import 'home_screen.dart';

class IntroScreen extends StatefulWidget {
  final ThemeController? themeController;
  final LocaleController? localeController;
  final VoidCallback? onGetStarted;

  const IntroScreen({
    super.key,
    this.themeController,
    this.localeController,
    this.onGetStarted,
  });

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  late final LocaleController _localeController;
  String _selectedLanguage = 'default';

  @override
  void initState() {
    super.initState();
    _localeController = widget.localeController ?? LocaleController();
    _selectedLanguage = _localeController.languageCode;
  }

  Future<void> _onGetStartedPressed() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('intro_shown', true);
      await _localeController.setApplicationLocales(_selectedLanguage);
    } catch (_) {}

    if (!mounted) return;

    if (widget.onGetStarted != null) {
      widget.onGetStarted!();
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => HomeScreen(
            themeController: widget.themeController,
            localeController: _localeController,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: _localeController,
      builder: (context, _) {
        final l10n = context.l10n;
        return Scaffold(
          backgroundColor: colorScheme.surface,
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.minHeight,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const SizedBox(height: 8),

                              // Lottie Animation View
                              Lottie.asset(
                                'assets/lottie/education.json',
                                height: 280,
                                fit: BoxFit.contain,
                                repeat: true,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    height: 240,
                                    alignment: Alignment.center,
                                    child: Icon(
                                      Icons.school_rounded,
                                      size: 100,
                                      color: colorScheme.primary,
                                    ),
                                  );
                                },
                              ),

                              const SizedBox(height: 16),

                              // Headline
                              Text(
                                l10n.welcome_headline,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.onSurface,
                                ),
                              ),

                              const SizedBox(height: 10),

                              // Summary
                              Text(
                                l10n.welcome_summary,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  height: 1.4,
                                ),
                              ),

                              const SizedBox(height: 24),

                              // Language Selection Card
                              Material(
                                color: colorScheme.surfaceContainer,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  side: BorderSide(
                                    color: colorScheme.outlineVariant.withValues(alpha: 0.3),
                                    width: 1,
                                  ),
                                ),
                                elevation: 2,
                                shadowColor: Colors.black.withValues(alpha: 0.08),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(left: 4, bottom: 4),
                                        child: Text(
                                          l10n.select_language,
                                          style: theme.textTheme.titleMedium?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: colorScheme.onSurface,
                                          ),
                                        ),
                                      ),
                                      for (final option in LocaleController.supportedLanguages)
                                        _buildLanguageOption(
                                          title: option.code == 'default'
                                              ? l10n.lang_default
                                              : l10n.lang_bangla,
                                          value: option.code,
                                          colorScheme: colorScheme,
                                        ),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Get Started Button
                Padding(
                  padding: const EdgeInsets.only(
                    left: 24,
                    right: 24,
                    bottom: 20,
                    top: 8,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.primary,
                        foregroundColor: colorScheme.onPrimary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: _onGetStartedPressed,
                      child: Text(
                        l10n.get_started,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption({
    required String title,
    required String value,
    required ColorScheme colorScheme,
  }) {
    final isSelected = _selectedLanguage == value;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedLanguage = value;
        });
        _localeController.setApplicationLocales(value);
      },
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        child: Row(
          children: [
            Radio<String>(
              value: value,
              groupValue: _selectedLanguage,
              activeColor: colorScheme.primary,
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    _selectedLanguage = val;
                  });
                  _localeController.setApplicationLocales(val);
                }
              },
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected
                    ? colorScheme.primary
                    : colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
