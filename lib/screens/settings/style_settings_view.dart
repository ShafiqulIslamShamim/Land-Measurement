import 'package:material_ui/material_ui.dart';

import '../../controllers/theme_controller.dart';
import '../../l10n/l10n_ext.dart';
import 'painters.dart';
import 'settings_tiles.dart';
import 'style_illustration.dart';

/// Style settings.
class StyleSettingsView extends StatelessWidget {
  final ThemeController themeController;

  const StyleSettingsView({super.key, required this.themeController});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Text(
          l10n.style_settings,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: ListenableBuilder(
        listenable: Listenable.merge([
          themeController.mode,
          themeController.color,
          themeController.isAmoled,
          themeController.isDynamicSupported,
        ]),
        builder: (context, _) {
          final selectedMode = themeController.mode.value;
          final selectedColor = themeController.color.value;
          final isAmoledEnabled = themeController.isAmoled.value;
          final isDynamicSupported = themeController.isDynamicSupported.value;
          final dynamicThemeName = isDynamicSupported
              ? l10n.dynamic_color_default
              : l10n.pink_color_default;

          final palettes =
              <({AppThemeColor name, String label, List<Color> colors})>[
            (
              name: AppThemeColor.emerald,
              label: l10n.color_emerald,
              colors: const [
                Color(0xFFA2E0A4),
                Color(0xFF1B5339),
                Color(0xFF78D6C6),
              ],
            ),
            (
              name: AppThemeColor.blossom,
              label: l10n.color_blossom,
              colors: const [
                Color(0xFFF1B0E7),
                Color(0xFF532448),
                Color(0xFFF3B49F),
              ],
            ),
            (
              name: AppThemeColor.ocean,
              label: l10n.color_ocean,
              colors: const [
                Color(0xFFACC3FC),
                Color(0xFF323B52),
                Color(0xFFDFBCF6),
              ],
            ),
            (
              name: AppThemeColor.amber,
              label: l10n.color_amber,
              colors: const [
                Color(0xFFF9B983),
                Color(0xFF5E350C),
                Color(0xFFC7D36F),
              ],
            ),
            (
              name: AppThemeColor.coral,
              label: l10n.color_coral,
              colors: const [
                Color(0xFFFFAAA6),
                Color(0xFF502C32),
                Color(0xFFE2C08D),
              ],
            ),
          ];

          final themeModes = <({AppThemeMode mode, String label})>[
            (mode: AppThemeMode.system, label: l10n.theme_system),
            (mode: AppThemeMode.light, label: l10n.theme_light),
            (mode: AppThemeMode.dark, label: l10n.theme_dark),
          ];

          final padding = MediaQuery.paddingOf(context);

          return ListView(
            padding: EdgeInsets.only(
              left: padding.left,
              right: padding.right,
              bottom: padding.bottom,
            ),
            children: [
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: StyleIllustration(
                  selectedPalette: selectedColor,
                  isDynamicSupported: isDynamicSupported,
                ),
              ),
              const SizedBox(height: 24),
              SectionTitle(title: l10n.accents_and_schemes),
              SettingsSection(
                children: [
                  SettingItem(
                    headlineText: dynamicThemeName,
                    supportingText: isDynamicSupported
                        ? l10n.dynamic_theme_sub
                        : l10n.fallback_theme_sub,
                    leadingContent: const Icon(Icons.palette),
                    trailingContent: selectedColor == AppThemeColor.dynamic
                        ? Icon(
                            Icons.check,
                            color: Theme.of(context).colorScheme.primary,
                          )
                        : null,
                    onTap: () {
                      themeController.updateThemeColor(AppThemeColor.dynamic);
                    },
                  ),
                  const SettingsSectionDivider(),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 16,
                      bottom: 20,
                      left: 16,
                      right: 16,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        for (final palette in palettes)
                          _PaletteOption(
                            name: palette.name,
                            label: palette.label,
                            colors: palette.colors,
                            selectedPalette: selectedColor,
                            onTap: () {
                              themeController.updateThemeColor(palette.name);
                            },
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SettingsSectionDivider(),
              SectionTitle(title: l10n.preferred_theme_mode),
              SettingsSection(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        for (final (index, entry) in themeModes.indexed) ...[
                          if (index > 0) const SizedBox(width: 10),
                          _ThemeButton(
                            label: entry.label,
                            isSelected: selectedMode == entry.mode,
                            onTap: () {
                              themeController.updateThemeMode(entry.mode);
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              const SettingsSectionDivider(),
              SectionTitle(title: l10n.display_options),
              SettingsSection(
                children: [
                  SettingItem(
                    headlineText: l10n.amoled_black_mode,
                    supportingText: l10n.amoled_sub,
                    leadingContent: const Icon(Icons.dark_mode),
                    trailingContent: Switch(
                      value: isAmoledEnabled,
                      onChanged: (value) {
                        themeController.updateAmoled(value);
                      },
                    ),
                    onTap: () {
                      themeController.updateAmoled(!isAmoledEnabled);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }
}

class _PaletteOption extends StatelessWidget {
  final AppThemeColor name;
  final String label;
  final List<Color> colors;
  final AppThemeColor selectedPalette;
  final VoidCallback onTap;

  const _PaletteOption({
    required this.name,
    required this.label,
    required this.colors,
    required this.selectedPalette,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedPalette == name;
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: SizedBox(
                width: 38,
                height: 38,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(38, 38),
                      painter: PaletteCirclePainter(
                        colors: colors,
                        isSelected: isSelected,
                      ),
                    ),
                    if (isSelected)
                      Icon(
                        Icons.check,
                        color: Colors.white.withValues(alpha: 0.8),
                        size: 16,
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: isSelected
                  ? colorScheme.primary
                  : colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Expanded(
      child: SizedBox(
        height: 48,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.zero,
            backgroundColor: isSelected
                ? colorScheme.primaryContainer
                : Colors.transparent,
            foregroundColor: isSelected
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSurfaceVariant,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            side: isSelected
                ? BorderSide.none
                : BorderSide(color: colorScheme.surfaceContainerHighest),
          ),
          onPressed: onTap,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
