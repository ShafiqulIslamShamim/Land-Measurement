import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../controllers/theme_controller.dart';
import '../screens/home_screen.dart';
import '../screens/settings/settings_screen.dart';

class ShortcutService {
  static final ShortcutService _instance = ShortcutService._internal();
  factory ShortcutService() => _instance;
  ShortcutService._internal();

  static const MethodChannel _channel =
      MethodChannel('com.shamim.landmeasurement/shortcut');

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  ThemeController? themeController;

  void init(ThemeController controller) {
    themeController = controller;

    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onShortcutReceived') {
        final shortcut = call.arguments?.toString();
        if (shortcut != null) {
          handleShortcut(shortcut);
        }
      }
    });

    // Check for cold-start shortcut after first frame is drawn
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        final initialShortcut =
            await _channel.invokeMethod<String>('getInitialShortcut');
        if (initialShortcut != null) {
          handleShortcut(initialShortcut);
        }
      } catch (_) {}
    });
  }

  void handleShortcut(String shortcut, {int attempts = 0}) {
    final nav = navigatorKey.currentState;
    if (nav == null) {
      // Retry briefly for a cold-start shortcut, but never schedule a callback
      // on every frame forever if the navigator never attaches.
      if (attempts >= 120) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        handleShortcut(shortcut, attempts: attempts + 1);
      });
      return;
    }

    // init() registers the handler only after the controller is set. Without
    // it we would build a detached, un-loaded and never-disposed controller.
    final controller = themeController;
    if (controller == null) return;

    final normalized = shortcut.replaceAll('/', '').toLowerCase().trim();

    if (normalized == 'settings') {
      // Pop to root then navigate to SettingsScreen
      nav.popUntil((route) => route.isFirst);
      nav.push(
        MaterialPageRoute(
          builder: (_) => SettingsScreen(themeController: controller),
        ),
      );
    } else if (normalized == 'main' || normalized == 'home') {
      // Pop back to root HomeScreen
      nav.popUntil((route) => route.isFirst);
    }
  }
}
