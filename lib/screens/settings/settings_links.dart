import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/app_localizations.dart';
import '../../l10n/l10n_ext.dart';

/// Opens a URL in an external browser.
Future<void> openUrl(BuildContext context, String urlString) async {
  // Resolve localizations before any await, and tolerate an already
  // deactivated context (a caller may dismiss its dialog first).
  AppLocalizations l10n;
  try {
    l10n = context.l10n;
  } catch (_) {
    return;
  }

  final uri = Uri.tryParse(urlString);
  // Never hand an arbitrary scheme to the OS: store API responses and other
  // external input may contain custom/market/javascript/file URLs.
  if (uri == null || (uri.scheme != 'https' && uri.scheme != 'http')) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.could_not_open_link)));
    }
    return;
  }

  try {
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.could_not_open_link)));
      }
    }
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.could_not_open_link)));
    }
  }
}

/// Opens an email client.
Future<void> openEmail(BuildContext context, String toEmail) async {
  final l10n = context.l10n;
  String appName = 'Empty App';
  String versionName = '1.0';
  String versionCode = '1';

  try {
    final packageInfo = await PackageInfo.fromPlatform();

    appName = packageInfo.appName;
    versionName = packageInfo.version;
    versionCode = packageInfo.buildNumber;
  } catch (_) {}

  final subject = '${l10n.feedback} - $appName v$versionName (Code: $versionCode)';

  final emailUri = Uri(
    scheme: 'mailto',
    path: toEmail,
    queryParameters: {'subject': subject},
  );

  try {
    if (!await launchUrl(emailUri)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.no_email_client)),
        );
      }
    }
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.no_email_client)),
      );
    }
  }
}
