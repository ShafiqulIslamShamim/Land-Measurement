import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private static let shortcutChannelName = "com.shamim.landmeasurement/shortcut"
  private static var pendingShortcut: String?
  private static var shortcutChannel: FlutterMethodChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Cold start from a home-screen quick action. The Dart side asks for this
    // with `getInitialShortcut` once the first frame is drawn.
    if let item = launchOptions?[.shortcutItem] as? UIApplicationShortcutItem {
      AppDelegate.pendingShortcut = item.type
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    let channel = FlutterMethodChannel(
      name: AppDelegate.shortcutChannelName,
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { call, result in
      if call.method == "getInitialShortcut" {
        result(AppDelegate.pendingShortcut)
        AppDelegate.pendingShortcut = nil
      } else {
        result(FlutterMethodNotImplemented)
      }
    }
    AppDelegate.shortcutChannel = channel
  }

  /// Called by SceneDelegate when a quick action is tapped.
  static func sendShortcut(_ type: String) {
    if let channel = shortcutChannel {
      channel.invokeMethod("onShortcutReceived", arguments: type)
    } else {
      // Channel not ready yet; ShortcutService will poll getInitialShortcut.
      pendingShortcut = type
    }
  }
}
