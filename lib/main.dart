import 'dart:ui' show PlatformDispatcher;

import 'package:dynamic_color/dynamic_color.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'controllers/locale_controller.dart';
import 'controllers/theme_controller.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';
import 'screens/home_screen.dart';
import 'screens/intro_screen.dart';
import 'services/custom_units_service.dart';
import 'services/history_service.dart';
import 'services/shortcut_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase must be initialized before any analytics/crashlytics call.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Forward Flutter framework errors to Crashlytics as fatal crashes.
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  // Forward asynchronous errors that escape the Flutter framework.
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  await HistoryService().init();
  await CustomUnitsService().init();
  await LocaleController().loadSettings();
  final prefs = await SharedPreferences.getInstance();
  final bool introShown = prefs.getBool('intro_shown') ?? false;
  runApp(LandMeasurementApp(introShown: introShown));
}

class LandMeasurementApp extends StatefulWidget {
  final bool introShown;

  const LandMeasurementApp({super.key, this.introShown = false});

  @override
  State<LandMeasurementApp> createState() => _LandMeasurementAppState();
}

class _LandMeasurementAppState extends State<LandMeasurementApp> {
  final ThemeController themeController = ThemeController();
  final LocaleController localeController = LocaleController();
  late bool _introShown = widget.introShown;

  @override
  void initState() {
    super.initState();
    themeController.loadSettings();
    localeController.loadSettings();
    ShortcutService().init(themeController);
  }

  @override
  void dispose() {
    themeController.dispose();
    localeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        final hasDynamic = lightDynamic != null || darkDynamic != null;
        if (themeController.isDynamicSupported.value != hasDynamic) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            themeController.isDynamicSupported.value = hasDynamic;
          });
        }

        return ListenableBuilder(
          listenable: Listenable.merge([
            themeController.mode,
            themeController.color,
            themeController.isAmoled,
            themeController.isDynamicSupported,
            localeController,
          ]),
          builder: (context, _) {
            final selectedMode = themeController.mode.value;
            final selectedColor = themeController.color.value;
            final isAmoled = themeController.isAmoled.value;
            final dynamicSeed = lightDynamic?.primary ?? darkDynamic?.primary;

            final lightScheme = createColorScheme(
              brightness: Brightness.light,
              selectedColor: selectedColor,
              dynamicSeed: dynamicSeed,
            );

            final darkScheme = createColorScheme(
              brightness: Brightness.dark,
              selectedColor: selectedColor,
              dynamicSeed: dynamicSeed,
            );

            final effectiveDarkScheme = isAmoled
                ? darkScheme.copyWith(
                    surface: Colors.black,
                    surfaceDim: Colors.black,
                    surfaceBright: Colors.black,
                    surfaceContainerLowest: Colors.black,
                    surfaceContainerLow: Colors.black,
                    surfaceContainer: Colors.black,
                    surfaceContainerHigh: Colors.black,
                    surfaceContainerHighest: Colors.black,
                  )
                : darkScheme;

            return MaterialApp(
              navigatorKey: ShortcutService().navigatorKey,
              navigatorObservers: [
                FirebaseAnalyticsObserver(
                  analytics: FirebaseAnalytics.instance,
                ),
              ],
              debugShowCheckedModeBanner: false,
              locale: localeController.locale,

              supportedLocales: LocaleController.supportedLocales,

              localeResolutionCallback: (deviceLocale, supportedLocales) {
                if (deviceLocale != null) {
                  for (final supported in supportedLocales) {
                    if (supported.languageCode == deviceLocale.languageCode) {
                      return supported;
                    }
                  }
                }
                return const Locale('en');
              },

              localizationsDelegates: [
                AppLocalizations.delegate,
                ...GlobalMaterialLocalizations.delegates,
              ],

              theme: ThemeData(
                colorScheme: lightScheme,
                useMaterial3: true,
                scaffoldBackgroundColor: lightScheme.surface,
                appBarTheme: AppBarTheme(backgroundColor: lightScheme.surface),
                navigationBarTheme: NavigationBarThemeData(
                  backgroundColor: lightScheme.surface,
                  indicatorColor: lightScheme.secondaryContainer,
                ),
              ),

              darkTheme: ThemeData(
                colorScheme: effectiveDarkScheme,
                useMaterial3: true,
                scaffoldBackgroundColor: isAmoled
                    ? Colors.black
                    : effectiveDarkScheme.surface,
                appBarTheme: AppBarTheme(
                  backgroundColor: isAmoled
                      ? Colors.black
                      : effectiveDarkScheme.surface,
                ),
                navigationBarTheme: NavigationBarThemeData(
                  backgroundColor: isAmoled
                      ? Colors.black
                      : effectiveDarkScheme.surface,
                  indicatorColor: effectiveDarkScheme.secondaryContainer,
                ),
              ),

              themeMode: switch (selectedMode) {
                AppThemeMode.system => ThemeMode.system,
                AppThemeMode.light => ThemeMode.light,
                AppThemeMode.dark => ThemeMode.dark,
              },

              home: !_introShown
                  ? IntroScreen(
                      themeController: themeController,
                      localeController: localeController,
                      onGetStarted: () {
                        setState(() {
                          _introShown = true;
                        });
                      },
                    )
                  : HomeScreen(
                      themeController: themeController,
                      localeController: localeController,
                    ),

              builder: (context, child) {
                final brightness = MediaQuery.platformBrightnessOf(context);

                final bool isDark = switch (selectedMode) {
                  AppThemeMode.system => brightness == Brightness.dark,
                  AppThemeMode.light => false,
                  AppThemeMode.dark => true,
                };

                final surfaceColor = isDark
                    ? (isAmoled ? Colors.black : effectiveDarkScheme.surface)
                    : lightScheme.surface;

                final systemUiStyle = SystemUiOverlayStyle(
                  systemNavigationBarColor: surfaceColor,
                  systemNavigationBarIconBrightness: isDark
                      ? Brightness.light
                      : Brightness.dark,
                  systemNavigationBarContrastEnforced: false,
                  statusBarColor:
                      Colors.transparent, // Clean transparent status bar
                  statusBarIconBrightness: isDark
                      ? Brightness.light
                      : Brightness.dark,
                  statusBarBrightness: isDark
                      ? Brightness.dark
                      : Brightness.light,
                );

                return AnnotatedRegion<SystemUiOverlayStyle>(
                  value: systemUiStyle,
                  child: child ?? const SizedBox.shrink(),
                );
              },
            );
          },
        );
      },
    );
  }

  ColorScheme createColorScheme({
    required Brightness brightness,
    required AppThemeColor selectedColor,
    required Color? dynamicSeed,
  }) {
    final seedColor = switch (selectedColor) {
      AppThemeColor.emerald => Colors.green,
      AppThemeColor.blossom => Colors.pink,
      AppThemeColor.ocean => Colors.blue,
      AppThemeColor.amber => Colors.amber,
      AppThemeColor.coral => Colors.deepOrange,
      AppThemeColor.dynamic => dynamicSeed ?? const Color(0xFFE11E34),
    };

    return ColorScheme.fromSeed(seedColor: seedColor, brightness: brightness);
  }
}
