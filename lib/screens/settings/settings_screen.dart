import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../controllers/locale_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../l10n/l10n_ext.dart';
import 'check_update_dialog.dart';
import 'language_dialog.dart';
import 'news_updates_dialog.dart';
import 'settings_links.dart';
import 'settings_tiles.dart';
import 'style_settings_view.dart';

/// Main settings entry point.
class SettingsScreen extends StatelessWidget {
  final ThemeController themeController;
  final LocaleController? localeController;

  const SettingsScreen({
    super.key,
    required this.themeController,
    this.localeController,
  });

  @override
  Widget build(BuildContext context) {
    return MainSettingsView(
      themeController: themeController,
      localeController: localeController,
    );
  }
}

/// Main settings screen.
class MainSettingsView extends StatefulWidget {
  final ThemeController themeController;
  final LocaleController? localeController;

  const MainSettingsView({
    super.key,
    required this.themeController,
    this.localeController,
  });

  @override
  State<MainSettingsView> createState() => _MainSettingsViewState();
}

class _MainSettingsViewState extends State<MainSettingsView> {
  String appVersion = '1.0';

  bool showNewsDialog = false;
  bool showUpdateDialog = false;

  @override
  void initState() {
    super.initState();

    _getAppVersion();
  }

  Future<void> _getAppVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();

      if (mounted) {
        setState(() {
          appVersion = info.version.isNotEmpty ? info.version : '1.0';
        });
      }
    } catch (_) {}
  }

  void _openStyleSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            StyleSettingsView(themeController: widget.themeController),
      ),
    );
  }

  void _openLanguageDialog(BuildContext context) {
    showLanguageDialog(
      context: context,
      localeController: widget.localeController ?? LocaleController(),
      onLanguageChanged: () => setState(() {}),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localeCtrl = widget.localeController ?? LocaleController();

    return ListenableBuilder(
      listenable: localeCtrl,
      builder: (context, _) {
        final l10n = context.l10n;
        return Scaffold(
          backgroundColor: theme.colorScheme.surface,
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.maybePop(context),
            ),
            title: Text(
              l10n.settings,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          body: Builder(
            builder: (context) {
              final padding = MediaQuery.paddingOf(context);
              return Stack(
                children: [
                  ListView(
                    padding: EdgeInsets.only(
                      left: padding.left,
                      right: padding.right,
                      bottom: padding.bottom,
                    ),
                    children: [
                  const SizedBox(height: 4),

                  SectionTitle(title: l10n.appearance),

                  SettingsSection(
                    children: [
                      SettingItem(
                        headlineText: l10n.style,
                        supportingText: l10n.style_sub,
                        leadingContent: const Icon(Icons.palette),
                        trailingContent: const Icon(Icons.keyboard_arrow_right),
                        onTap: _openStyleSettings,
                      ),
                      const SettingsSectionDivider(),
                      SettingItem(
                        headlineText: l10n.select_language,
                        supportingText: localeCtrl.currentLanguageDisplayName,
                        leadingContent: const Icon(Icons.translate_rounded),
                        trailingContent: const Icon(Icons.keyboard_arrow_right),
                        onTap: () => _openLanguageDialog(context),
                      ),
                    ],
                  ),

                  const SettingsSectionDivider(),

                  SectionTitle(title: l10n.about),

                  SettingsSection(
                    children: [
                      SettingItem(
                        headlineText: l10n.developed_by,
                        supportingText: l10n.developer_name,
                        leadingContent: const Icon(Icons.person),
                        trailingContent: const Icon(Icons.keyboard_arrow_right),
                        onTap: () => openUrl(context, 'https://t.me/md_shamim12'),
                      ),

                      const SettingsSectionDivider(),

                      SettingItem(
                        headlineText: l10n.news_and_updates,
                        supportingText: l10n.news_and_updates_sub,
                        leadingContent: const Icon(Icons.campaign),
                        trailingContent: const Icon(Icons.keyboard_arrow_right),
                        onTap: () {
                          setState(() {
                            showNewsDialog = true;
                          });
                        },
                      ),

                      const SettingsSectionDivider(),

                      SettingItem(
                        headlineText: l10n.check_for_updates,
                        supportingText: l10n.check_for_updates_sub,
                        leadingContent: const Icon(Icons.system_update),
                        trailingContent: const Icon(Icons.keyboard_arrow_right),
                        onTap: () {
                          setState(() {
                            showUpdateDialog = true;
                          });
                        },
                      ),

                      const SettingsSectionDivider(),

                      SettingItem(
                        headlineText: l10n.version,
                        supportingText: appVersion,
                        leadingContent: const Icon(Icons.info),
                      ),

                      const SettingsSectionDivider(),

                      SettingItem(
                        headlineText: l10n.privacy_policy,
                        supportingText: l10n.privacy_policy_sub,
                        leadingContent: const Icon(Icons.privacy_tip),
                        trailingContent: const Icon(Icons.keyboard_arrow_right),
                        onTap: () => openUrl(
                          context,
                          'https://github.com/ShafiqulIslamShamim/Land-Measurement/blob/main/PrivacyPolicy.txt',
                        ),
                      ),
                    ],
                  ),

                  const SettingsSectionDivider(),

                  SectionTitle(title: l10n.support),

                  SettingsSection(
                    children: [
                      SettingItem(
                        headlineText: l10n.rate_us,
                        supportingText: l10n.rate_us_sub,
                        leadingContent: const Icon(Icons.star),
                        trailingContent: const Icon(Icons.keyboard_arrow_right),
                        onTap: () => openUrl(
                          context,
                          'https://play.google.com/store/apps/details?id=com.shamim.landmeasurement',
                        ),
                      ),

                      const SettingsSectionDivider(),

                      SettingItem(
                        headlineText: l10n.try_more_apps,
                        supportingText: l10n.try_more_apps_sub,
                        leadingContent: const Icon(Icons.shop),
                        trailingContent: const Icon(Icons.keyboard_arrow_right),
                        onTap: () => openUrl(
                          context,
                          'https://play.google.com/store/search?q=pub:Shafiqul%20Islam%20Shamim&c=apps',
                        ),
                      ),

                      const SettingsSectionDivider(),

                      SettingItem(
                        headlineText: l10n.feedback,
                        supportingText: l10n.feedback_sub,
                        leadingContent: const Icon(Icons.feedback),
                        trailingContent: const Icon(Icons.keyboard_arrow_right),
                        onTap: () => openEmail(
                          context,
                          'shafiqulislamshamimofficial@gmail.com',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),
                ],
              ),

              if (showNewsDialog)
                SafeArea(
                  top: false,
                  child: NewsUpdatesDialog(
                    onDismiss: () {
                      setState(() {
                        showNewsDialog = false;
                      });
                    },
                    onFacebookClick: () => openUrl(
                      context,
                      'https://www.facebook.com/profile.php?id=61565454281998',
                    ),
                    onGithubClick: () =>
                        openUrl(context, 'https://github.com/ShafiqulIslamShamim/'),
                  ),
                ),

              if (showUpdateDialog)
                SafeArea(
                  top: false,
                  child: CheckUpdateDialog(
                    onDismiss: () {
                      setState(() {
                        showUpdateDialog = false;
                      });
                    },
                  ),
                ),
            ],
          );
            },
          ),
        );
      },
    );
  }
}
