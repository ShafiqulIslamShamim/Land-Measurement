import 'package:material_ui/material_ui.dart';

import '../controllers/locale_controller.dart';
import '../controllers/theme_controller.dart';
import '../l10n/app_localizations.dart';
import '../l10n/l10n_ext.dart';
import '../services/custom_units_service.dart';
import '../services/history_service.dart';
import '../theme/app_input_decoration.dart';
import '../widgets/app_action_button.dart';
import '../widgets/category_pill.dart';
import '../widgets/custom_icons.dart';
import '../widgets/nav_card.dart';
import 'amount_of_land/circular_screen.dart';
import 'amount_of_land/height_based_screen.dart';
import 'amount_of_land/quadrilateral_menu_screen.dart';
import 'amount_of_land/rectangular_screen.dart';
import 'amount_of_land/scalene_screen.dart';
import 'amount_of_land/side_based_screen.dart';
import 'amount_of_land/square_screen.dart';
import 'amount_of_land/triangular_menu_screen.dart';
import 'conversion/land_area_conversion_screen.dart';
import 'conversion/linear_units_conversion_screen.dart';
import 'custom_settings/unit_customization_screen.dart';
import 'history_screen.dart';
import 'settings/settings_screen.dart';
import 'side_calculation/circular_side_screen.dart';
import 'side_calculation/quadrilateral_side_screen.dart';
import 'side_calculation/triangular_side_screen.dart';

class _SearchableItem {
  final String title;
  final String category;
  final String? subtitle;
  final Widget icon;
  final List<String> keywords;
  final Widget Function(BuildContext) builder;

  /// Whether the entry also appears in the default (non-search) home list.
  final bool showOnHome;

  const _SearchableItem({
    required this.title,
    required this.category,
    this.subtitle,
    required this.icon,
    this.keywords = const [],
    required this.builder,
    this.showOnHome = false,
  });
}

class HomeScreen extends StatefulWidget {
  final ThemeController? themeController;
  final LocaleController? localeController;

  const HomeScreen({super.key, this.themeController, this.localeController});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  ThemeController? _fallbackThemeController;
  String _searchQuery = '';

  /// Reuse one managed controller instead of creating a detached one whenever
  /// HomeScreen is constructed without an injected controller.
  ThemeController get appThemeController {
    final controller = widget.themeController;
    if (controller != null) return controller;
    return _fallbackThemeController ??= ThemeController()..loadSettings();
  }

  List<_SearchableItem>? _cachedItems;
  String? _cachedLanguageCode;

  /// The catalog only depends on the active localization, so it is rebuilt
  /// when the language changes instead of on every keystroke.
  List<_SearchableItem> _items(AppLocalizations l10n) {
    final languageCode = Localizations.localeOf(context).languageCode;
    if (_cachedItems == null || _cachedLanguageCode != languageCode) {
      _cachedItems = _getAllItems(l10n);
      _cachedLanguageCode = languageCode;
    }
    return _cachedItems!;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _fallbackThemeController?.dispose();
    super.dispose();
  }

  List<_SearchableItem> _getAllItems(AppLocalizations l10n) {
    return [
      // AMOUNT OF LAND
      _SearchableItem(
        title: l10n.quadrilateral,
        category: l10n.cat_amount_of_land,
        subtitle: l10n.quadrilateral_sub,
        icon: CustomIcons.quadrilateral(),
        keywords: const [
          'quadrilateral',
          'four sides',
          'rectangle',
          'square',
          'scalene',
          'area',
          'plot',
          'চতুর্ভুজ',
        ],
        builder: (_) => const QuadrilateralMenuScreen(),
        showOnHome: true,
      ),
      _SearchableItem(
        title: l10n.rectangular,
        category: l10n.cat_amount_of_land,
        subtitle: l10n.rectangular_sub,
        icon: CustomIcons.quadrilateral(),
        keywords: const [
          'rectangular',
          'rectangle',
          'length',
          'width',
          'plot',
          'area',
          'আয়তাকার',
          'জমি',
        ],
        builder: (_) => const RectangularScreen(),
      ),
      _SearchableItem(
        title: l10n.square,
        category: l10n.cat_amount_of_land,
        subtitle: l10n.square_sub,
        icon: CustomIcons.quadrilateral(),
        keywords: const ['square', 'side', 'equal', 'plot', 'area', 'বর্গাকার'],
        builder: (_) => const SquareScreen(),
      ),
      _SearchableItem(
        title: l10n.scalene,
        category: l10n.cat_amount_of_land,
        subtitle: l10n.scalene_sub,
        icon: CustomIcons.quadrilateral(),
        keywords: const [
          'scalene',
          'irregular',
          'four side',
          'average',
          'plot',
          'area',
          'বিসমবাহু',
          'গড় পদ্ধতি',
        ],
        builder: (_) => const ScaleneScreen(),
      ),
      _SearchableItem(
        title: l10n.circular,
        category: l10n.cat_amount_of_land,
        subtitle: l10n.circular_sub,
        icon: CustomIcons.circular(),
        keywords: const [
          'circular',
          'circle',
          'round',
          'radius',
          'plot',
          'area',
          'বৃত্তাকার',
        ],
        builder: (_) => const CircularScreen(),
        showOnHome: true,
      ),
      _SearchableItem(
        title: l10n.triangular,
        category: l10n.cat_amount_of_land,
        subtitle: l10n.triangular_sub,
        icon: CustomIcons.triangular(),
        keywords: const [
          'triangular',
          'triangle',
          'three sides',
          'heron',
          'height',
          'base',
          'plot',
          'area',
          'ত্রিভুজ',
        ],
        builder: (_) => const TriangularMenuScreen(),
        showOnHome: true,
      ),
      _SearchableItem(
        title: l10n.side_based_triangle,
        category: l10n.cat_amount_of_land,
        subtitle: l10n.side_based_triangle_sub,
        icon: CustomIcons.triangular(),
        keywords: const [
          'side-based',
          'side based',
          'triangle',
          'heron',
          '3 sides',
          'plot',
          'area',
          'তিন বাহু',
          'ত্রিভুজ',
        ],
        builder: (_) => const SideBasedScreen(),
      ),
      _SearchableItem(
        title: l10n.height_based_triangle,
        category: l10n.cat_amount_of_land,
        subtitle: l10n.height_based_triangle_sub,
        icon: CustomIcons.triangular(),
        keywords: const [
          'height-based',
          'height based',
          'base',
          'height',
          'triangle',
          'plot',
          'area',
          'উচ্চতা',
          'ভূমি',
          'ত্রিভুজ',
        ],
        builder: (_) => const HeightBasedScreen(),
      ),

      // CONVERSION
      _SearchableItem(
        title: l10n.land_area,
        category: l10n.cat_conversion,
        subtitle: l10n.land_area_sub,
        icon: CustomIcons.landArea(),
        keywords: const [
          'land area',
          'conversion',
          'shotok',
          'decimal',
          'katha',
          'bigha',
          'acre',
          'hectare',
          'sq ft',
          'sq m',
          'kani',
          'kora',
          'joistho',
          'বর্গফুট',
          'শতক',
          'কাঠা',
          'বিঘা',
          'একর',
          'রূপান্তর',
        ],
        builder: (_) => const LandAreaConversionScreen(),
        showOnHome: true,
      ),
      _SearchableItem(
        title: l10n.linear_units,
        category: l10n.cat_conversion,
        subtitle: l10n.linear_units_sub,
        icon: CustomIcons.linearUnits(),
        keywords: const [
          'linear units',
          'conversion',
          'length',
          'foot',
          'feet',
          'inch',
          'meter',
          'yard',
          'cubit',
          'cm',
          'mm',
          'haat',
          'ফুট',
          'ইঞ্চি',
          'মিটার',
          'দৈর্ঘ্য একক',
          'রূপান্তর',
        ],
        builder: (_) => const LinearUnitsConversionScreen(),
        showOnHome: true,
      ),

      // SIDE CALCULATION
      _SearchableItem(
        title: l10n.quadrilateral,
        category: l10n.cat_side_calculation,
        subtitle: l10n.quadrilateral_side_sub,
        icon: CustomIcons.quadrilateral(),
        keywords: const [
          'quadrilateral side',
          'side calculation',
          'length',
          'width',
          'বাহু নির্ণয়',
        ],
        builder: (_) => const QuadrilateralSideScreen(),
        showOnHome: true,
      ),
      _SearchableItem(
        title: l10n.circular,
        category: l10n.cat_side_calculation,
        subtitle: l10n.circular_side_sub,
        icon: CustomIcons.circular(),
        keywords: const [
          'circular side',
          'radius',
          'diameter',
          'circle',
          'বৃত্তাকার বাহু',
        ],
        builder: (_) => const CircularSideScreen(),
        showOnHome: true,
      ),
      _SearchableItem(
        title: l10n.triangular,
        category: l10n.cat_side_calculation,
        subtitle: l10n.triangular_side_sub,
        icon: CustomIcons.triangular(),
        keywords: const [
          'triangular side',
          'base',
          'height',
          'triangle',
          'ত্রিভুজ বাহু',
        ],
        builder: (_) => const TriangularSideScreen(),
        showOnHome: true,
      ),

      // CUSTOM SETTINGS
      _SearchableItem(
        title: l10n.unit_customization,
        category: l10n.cat_custom_settings,
        subtitle: l10n.unit_customization_sub,
        icon: CustomIcons.unitCustomization(),
        keywords: const [
          'custom settings',
          'unit customization',
          'kora',
          'joistho',
          'kani',
          'shotok',
          'custom unit',
          'কাস্টম সেটিংস',
          'ইউনিট কাস্টমাইজেশন',
          'একক',
          'কড়া',
          'যষ্টি',
          'জৈষ্ঠ্য',
          'কানি',
        ],
        builder: (_) => const UnitCustomizationScreen(),
        showOnHome: true,
      ),
    ];
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final isSearching = _searchQuery.isNotEmpty;
    final query = _searchQuery.toLowerCase();
    final categories = [
      l10n.cat_amount_of_land,
      l10n.cat_conversion,
      l10n.cat_side_calculation,
      l10n.cat_custom_settings,
    ];

    final allItems = _items(l10n);
    final filteredItems = isSearching
        ? allItems.where((item) {
            return item.title.toLowerCase().contains(query) ||
                item.category.toLowerCase().contains(query) ||
                (item.subtitle?.toLowerCase().contains(query) ?? false) ||
                item.keywords.any((k) => k.toLowerCase().contains(query));
          }).toList()
        : <_SearchableItem>[];

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          l10n.app_name,
          style: TextStyle(
            color: colorScheme.primary,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          AppActionButton(
            icon: Icons.refresh,
            tooltip: l10n.reset_app,
            onTap: () async {
              _clearSearch();
              // Actually reload every locally persisted store so the
              // "data refreshed" confirmation is truthful.
              await Future.wait([
                HistoryService().init(),
                CustomUnitsService().init(),
                (widget.localeController ?? LocaleController()).loadSettings(),
                appThemeController.loadSettings(),
              ]);
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.app_data_refreshed),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
          ),
          AppActionButton(
            icon: Icons.history,
            tooltip: l10n.history,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
          ),
          AppActionButton(
            icon: Icons.settings_outlined,
            tooltip: l10n.settings,
            onTap: () {
              final controller = appThemeController;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsScreen(
                    themeController: controller,
                    localeController: widget.localeController,
                  ),
                ),
              );
            },
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 14),
              child: TextField(
                controller: _searchController,
                onChanged: (val) => setState(() => _searchQuery = val.trim()),
                style: TextStyle(color: colorScheme.onSurface, fontSize: 15),
                decoration: appInputDecoration(
                  context,
                  hintText: l10n.search_hint,
                  borderRadius: 16,
                  horizontalPadding: 16,
                  hintFontSize: 14,
                ).copyWith(
                  prefixIcon: Icon(
                    Icons.search,
                    color: colorScheme.primary,
                    size: 22,
                  ),
                  suffixIcon: isSearching
                      ? IconButton(
                          icon: Icon(
                            Icons.clear,
                            color: colorScheme.onSurfaceVariant,
                            size: 20,
                          ),
                          onPressed: _clearSearch,
                        )
                      : null,
                ),
              ),
            ),

            if (isSearching) ...[
              if (filteredItems.isEmpty)
                _NoResults(
                  query: _searchQuery,
                  onClear: _clearSearch,
                )
              else ...[
                for (final category in categories) ...[
                  if (filteredItems.any((i) => i.category == category)) ...[
                    CategoryPill(title: category),
                    for (final item
                        in filteredItems.where((i) => i.category == category))
                      NavCard(
                        title: item.title,
                        subtitle: item.subtitle,
                        icon: item.icon,
                        onTap: () => _openItem(item),
                      ),
                    const SizedBox(height: 8),
                  ],
                ],
              ],
            ] else ...[
              for (final category in categories) ...[
                CategoryPill(title: category),
                for (final item in allItems
                    .where((i) => i.showOnHome && i.category == category))
                  NavCard(
                    title: item.title,
                    icon: item.icon,
                    onTap: () => _openItem(item),
                  ),
                const SizedBox(height: 8),
              ],
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }

  void _openItem(_SearchableItem item) {
    Navigator.push(context, MaterialPageRoute(builder: item.builder));
  }
}

class _NoResults extends StatelessWidget {
  final String query;
  final VoidCallback onClear;

  const _NoResults({required this.query, required this.onClear});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHigh,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.search_off_outlined,
                size: 36,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.no_results_found,
              style: TextStyle(
                color: colorScheme.primary,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.no_calculations_matching(query),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colorScheme.onSurfaceVariant,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.clear, size: 16),
              label: Text(l10n.clear_search),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: colorScheme.primary),
                foregroundColor: colorScheme.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
