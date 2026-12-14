import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en')
  ];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'Land Measurement'**
  String get app_name;

  /// No description provided for @app_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Professional Land Measurement & Surveying Calculator'**
  String get app_subtitle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search tools, shapes, conversions...'**
  String get search_hint;

  /// No description provided for @reset_app.
  ///
  /// In en, this message translates to:
  /// **'Reset App'**
  String get reset_app;

  /// No description provided for @app_data_refreshed.
  ///
  /// In en, this message translates to:
  /// **'App data refreshed'**
  String get app_data_refreshed;

  /// No description provided for @recent_calculations.
  ///
  /// In en, this message translates to:
  /// **'Recent Calculations'**
  String get recent_calculations;

  /// No description provided for @see_all.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get see_all;

  /// No description provided for @no_history.
  ///
  /// In en, this message translates to:
  /// **'No calculations saved yet'**
  String get no_history;

  /// No description provided for @clear_history.
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get clear_history;

  /// No description provided for @no_results_found.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get no_results_found;

  /// Search empty state message
  ///
  /// In en, this message translates to:
  /// **'No calculations or tools matching \"{query}\"'**
  String no_calculations_matching(String query);

  /// No description provided for @clear_search.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clear_search;

  /// No description provided for @cat_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get cat_all;

  /// No description provided for @cat_amount_of_land.
  ///
  /// In en, this message translates to:
  /// **'Area calculation'**
  String get cat_amount_of_land;

  /// No description provided for @cat_side_calculation.
  ///
  /// In en, this message translates to:
  /// **'Side calculation'**
  String get cat_side_calculation;

  /// No description provided for @cat_conversion.
  ///
  /// In en, this message translates to:
  /// **'Conversion'**
  String get cat_conversion;

  /// No description provided for @quadrilateral.
  ///
  /// In en, this message translates to:
  /// **'Quadrilateral'**
  String get quadrilateral;

  /// No description provided for @quadrilateral_sub.
  ///
  /// In en, this message translates to:
  /// **'Rectangular, Square, Scalene menu'**
  String get quadrilateral_sub;

  /// No description provided for @rectangular.
  ///
  /// In en, this message translates to:
  /// **'Rectangular'**
  String get rectangular;

  /// No description provided for @rectangular_sub.
  ///
  /// In en, this message translates to:
  /// **'Length × Width calculation'**
  String get rectangular_sub;

  /// No description provided for @square.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get square;

  /// No description provided for @square_sub.
  ///
  /// In en, this message translates to:
  /// **'Side × Side calculation'**
  String get square_sub;

  /// No description provided for @scalene.
  ///
  /// In en, this message translates to:
  /// **'Scalene'**
  String get scalene;

  /// No description provided for @scalene_sub.
  ///
  /// In en, this message translates to:
  /// **'Average method (4 sides)'**
  String get scalene_sub;

  /// No description provided for @circular.
  ///
  /// In en, this message translates to:
  /// **'Circular'**
  String get circular;

  /// No description provided for @circular_sub.
  ///
  /// In en, this message translates to:
  /// **'Radius based circular plot'**
  String get circular_sub;

  /// No description provided for @triangular.
  ///
  /// In en, this message translates to:
  /// **'Triangular'**
  String get triangular;

  /// No description provided for @triangular_sub.
  ///
  /// In en, this message translates to:
  /// **'Side-based & Height-based menu'**
  String get triangular_sub;

  /// No description provided for @side_based.
  ///
  /// In en, this message translates to:
  /// **'Side-based'**
  String get side_based;

  /// No description provided for @height_based.
  ///
  /// In en, this message translates to:
  /// **'Height-based'**
  String get height_based;

  /// No description provided for @side_based_triangle.
  ///
  /// In en, this message translates to:
  /// **'Side-based Triangle'**
  String get side_based_triangle;

  /// No description provided for @side_based_triangle_sub.
  ///
  /// In en, this message translates to:
  /// **'Heron\'s formula (3 sides)'**
  String get side_based_triangle_sub;

  /// No description provided for @height_based_triangle.
  ///
  /// In en, this message translates to:
  /// **'Height-based Triangle'**
  String get height_based_triangle;

  /// No description provided for @height_based_triangle_sub.
  ///
  /// In en, this message translates to:
  /// **'0.5 × Base × Height'**
  String get height_based_triangle_sub;

  /// No description provided for @land_area.
  ///
  /// In en, this message translates to:
  /// **'Land area'**
  String get land_area;

  /// No description provided for @land_area_sub.
  ///
  /// In en, this message translates to:
  /// **'Shotok, Katha, Bigha, Acre, Sq Ft, Sq M...'**
  String get land_area_sub;

  /// No description provided for @linear_units.
  ///
  /// In en, this message translates to:
  /// **'Linear units'**
  String get linear_units;

  /// No description provided for @linear_units_sub.
  ///
  /// In en, this message translates to:
  /// **'Foot, Inch, Meter, Yard, Cubit, CM, MM...'**
  String get linear_units_sub;

  /// No description provided for @quadrilateral_side_sub.
  ///
  /// In en, this message translates to:
  /// **'Length / Width from Area'**
  String get quadrilateral_side_sub;

  /// No description provided for @circular_side_sub.
  ///
  /// In en, this message translates to:
  /// **'Radius / Diameter from Area'**
  String get circular_side_sub;

  /// No description provided for @triangular_side_sub.
  ///
  /// In en, this message translates to:
  /// **'Base / Height from Area'**
  String get triangular_side_sub;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @style.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get style;

  /// No description provided for @style_sub.
  ///
  /// In en, this message translates to:
  /// **'Theme mode • Color palette • AMOLED'**
  String get style_sub;

  /// No description provided for @select_language.
  ///
  /// In en, this message translates to:
  /// **'Select language'**
  String get select_language;

  /// No description provided for @select_language_sub.
  ///
  /// In en, this message translates to:
  /// **'Choose app display language'**
  String get select_language_sub;

  /// No description provided for @language_system.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get language_system;

  /// No description provided for @language_en.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get language_en;

  /// No description provided for @language_bn.
  ///
  /// In en, this message translates to:
  /// **'বাংলা (Bangla)'**
  String get language_bn;

  /// No description provided for @app_intro.
  ///
  /// In en, this message translates to:
  /// **'App Intro'**
  String get app_intro;

  /// No description provided for @app_intro_sub.
  ///
  /// In en, this message translates to:
  /// **'View welcome guide & language selection'**
  String get app_intro_sub;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @developed_by.
  ///
  /// In en, this message translates to:
  /// **'Developed by'**
  String get developed_by;

  /// No description provided for @developer_name.
  ///
  /// In en, this message translates to:
  /// **'Shafiqul Islam Shamim'**
  String get developer_name;

  /// No description provided for @news_and_updates.
  ///
  /// In en, this message translates to:
  /// **'News & Updates'**
  String get news_and_updates;

  /// No description provided for @news_and_updates_sub.
  ///
  /// In en, this message translates to:
  /// **'Follow Facebook and GitHub channels'**
  String get news_and_updates_sub;

  /// No description provided for @check_for_updates.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get check_for_updates;

  /// No description provided for @check_for_updates_sub.
  ///
  /// In en, this message translates to:
  /// **'Check for updates on Play Store / App Store'**
  String get check_for_updates_sub;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacy_policy;

  /// No description provided for @privacy_policy_sub.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy • Terms & conditions'**
  String get privacy_policy_sub;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @rate_us.
  ///
  /// In en, this message translates to:
  /// **'Rate us'**
  String get rate_us;

  /// No description provided for @rate_us_sub.
  ///
  /// In en, this message translates to:
  /// **'Every star makes us better'**
  String get rate_us_sub;

  /// No description provided for @try_more_apps.
  ///
  /// In en, this message translates to:
  /// **'Try more apps'**
  String get try_more_apps;

  /// No description provided for @try_more_apps_sub.
  ///
  /// In en, this message translates to:
  /// **'Try more amazing apps from us'**
  String get try_more_apps_sub;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @feedback_sub.
  ///
  /// In en, this message translates to:
  /// **'Tell us how we can improve'**
  String get feedback_sub;

  /// No description provided for @style_settings.
  ///
  /// In en, this message translates to:
  /// **'Style Settings'**
  String get style_settings;

  /// No description provided for @accents_and_schemes.
  ///
  /// In en, this message translates to:
  /// **'Accents & Schemes'**
  String get accents_and_schemes;

  /// No description provided for @dynamic_color_default.
  ///
  /// In en, this message translates to:
  /// **'Dynamic Color Theme (Default)'**
  String get dynamic_color_default;

  /// No description provided for @pink_color_default.
  ///
  /// In en, this message translates to:
  /// **'Crimson-Red Color Theme (Default)'**
  String get pink_color_default;

  /// No description provided for @dynamic_theme_sub.
  ///
  /// In en, this message translates to:
  /// **'Adaptive Android system theme'**
  String get dynamic_theme_sub;

  /// No description provided for @fallback_theme_sub.
  ///
  /// In en, this message translates to:
  /// **'Default Crimson-Red theme (dynamic color unavailable)'**
  String get fallback_theme_sub;

  /// No description provided for @preferred_theme_mode.
  ///
  /// In en, this message translates to:
  /// **'Preferred Theme Mode'**
  String get preferred_theme_mode;

  /// No description provided for @theme_system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get theme_system;

  /// No description provided for @theme_light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get theme_light;

  /// No description provided for @theme_dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get theme_dark;

  /// No description provided for @display_options.
  ///
  /// In en, this message translates to:
  /// **'Display Options'**
  String get display_options;

  /// No description provided for @amoled_black_mode.
  ///
  /// In en, this message translates to:
  /// **'AMOLED Black Mode'**
  String get amoled_black_mode;

  /// No description provided for @amoled_sub.
  ///
  /// In en, this message translates to:
  /// **'Uses pitch-black background to save battery'**
  String get amoled_sub;

  /// No description provided for @welcome_headline.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Land Measurement'**
  String get welcome_headline;

  /// No description provided for @welcome_summary.
  ///
  /// In en, this message translates to:
  /// **'Accurate & Reliable Modern Land Measurement Solution'**
  String get welcome_summary;

  /// No description provided for @get_started.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get get_started;

  /// No description provided for @lang_default.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get lang_default;

  /// No description provided for @lang_bangla.
  ///
  /// In en, this message translates to:
  /// **'Bangla'**
  String get lang_bangla;

  /// No description provided for @lang_english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get lang_english;

  /// No description provided for @checking_for_updates.
  ///
  /// In en, this message translates to:
  /// **'Checking for Updates...'**
  String get checking_for_updates;

  /// No description provided for @connecting_to_store.
  ///
  /// In en, this message translates to:
  /// **'Connecting to Play Store / App Store...'**
  String get connecting_to_store;

  /// No description provided for @new_update_available.
  ///
  /// In en, this message translates to:
  /// **'New Update Available!'**
  String get new_update_available;

  /// No description provided for @new_update_on_store.
  ///
  /// In en, this message translates to:
  /// **'New Update on {store}!'**
  String new_update_on_store(String store);

  /// No description provided for @version_available_on.
  ///
  /// In en, this message translates to:
  /// **'Version v{version} is now available on {store}.'**
  String version_available_on(String version, String store);

  /// No description provided for @current_installed.
  ///
  /// In en, this message translates to:
  /// **'Current installed: v{version} (Build {build})'**
  String current_installed(String version, int build);

  /// No description provided for @whats_new.
  ///
  /// In en, this message translates to:
  /// **'What\'s New:'**
  String get whats_new;

  /// No description provided for @update_now.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get update_now;

  /// No description provided for @update_on_store.
  ///
  /// In en, this message translates to:
  /// **'Update on {store}'**
  String update_on_store(String store);

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @update_check_failed.
  ///
  /// In en, this message translates to:
  /// **'Update Check Failed'**
  String get update_check_failed;

  /// No description provided for @app_up_to_date.
  ///
  /// In en, this message translates to:
  /// **'Your App Is Up To Date!'**
  String get app_up_to_date;

  /// No description provided for @no_updates_found.
  ///
  /// In en, this message translates to:
  /// **'No newer updates found on {store}.'**
  String no_updates_found(String store);

  /// No description provided for @awesome.
  ///
  /// In en, this message translates to:
  /// **'Awesome'**
  String get awesome;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @calculate.
  ///
  /// In en, this message translates to:
  /// **'Calculate'**
  String get calculate;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copied;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @result.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get result;

  /// No description provided for @total_area.
  ///
  /// In en, this message translates to:
  /// **'Total Area'**
  String get total_area;

  /// No description provided for @length.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get length;

  /// No description provided for @width.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get width;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @base.
  ///
  /// In en, this message translates to:
  /// **'Base'**
  String get base;

  /// No description provided for @radius.
  ///
  /// In en, this message translates to:
  /// **'Radius'**
  String get radius;

  /// No description provided for @side.
  ///
  /// In en, this message translates to:
  /// **'Side'**
  String get side;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @convert.
  ///
  /// In en, this message translates to:
  /// **'Convert'**
  String get convert;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @feet.
  ///
  /// In en, this message translates to:
  /// **'Feet'**
  String get feet;

  /// No description provided for @inch_if_any.
  ///
  /// In en, this message translates to:
  /// **'Inch(if any) (0-11)'**
  String get inch_if_any;

  /// No description provided for @enter_value_length.
  ///
  /// In en, this message translates to:
  /// **'Enter value (length)'**
  String get enter_value_length;

  /// No description provided for @first_side.
  ///
  /// In en, this message translates to:
  /// **'First side'**
  String get first_side;

  /// No description provided for @second_side.
  ///
  /// In en, this message translates to:
  /// **'Second side'**
  String get second_side;

  /// No description provided for @third_side.
  ///
  /// In en, this message translates to:
  /// **'Third side'**
  String get third_side;

  /// No description provided for @base_or_height.
  ///
  /// In en, this message translates to:
  /// **'Base or height'**
  String get base_or_height;

  /// No description provided for @amount_of_land_input.
  ///
  /// In en, this message translates to:
  /// **'Amount of land'**
  String get amount_of_land_input;

  /// No description provided for @first_length_foot.
  ///
  /// In en, this message translates to:
  /// **'First Length (Foot)'**
  String get first_length_foot;

  /// No description provided for @second_length_foot.
  ///
  /// In en, this message translates to:
  /// **'Second Length (Foot)'**
  String get second_length_foot;

  /// No description provided for @first_width_foot.
  ///
  /// In en, this message translates to:
  /// **'First Width (Foot)'**
  String get first_width_foot;

  /// No description provided for @second_width_foot.
  ///
  /// In en, this message translates to:
  /// **'Second Width (Foot)'**
  String get second_width_foot;

  /// No description provided for @please_enter_valid_radius.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid radius'**
  String get please_enter_valid_radius;

  /// No description provided for @please_enter_valid_length_width.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid length and width'**
  String get please_enter_valid_length_width;

  /// No description provided for @please_enter_valid_length.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid length'**
  String get please_enter_valid_length;

  /// No description provided for @please_enter_valid_lengths_widths.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid lengths and widths'**
  String get please_enter_valid_lengths_widths;

  /// No description provided for @please_enter_valid_sides.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid lengths for all three sides'**
  String get please_enter_valid_sides;

  /// No description provided for @please_enter_valid_base_height.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid base and height values'**
  String get please_enter_valid_base_height;

  /// No description provided for @please_enter_valid_amount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get please_enter_valid_amount;

  /// No description provided for @please_enter_valid_amount_of_land.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount of land'**
  String get please_enter_valid_amount_of_land;

  /// No description provided for @please_enter_valid_first_side.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid first side'**
  String get please_enter_valid_first_side;

  /// No description provided for @please_enter_valid_base_or_height.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid base or height'**
  String get please_enter_valid_base_or_height;

  /// No description provided for @calculation_history.
  ///
  /// In en, this message translates to:
  /// **'Calculation History'**
  String get calculation_history;

  /// No description provided for @clear_all_history_title.
  ///
  /// In en, this message translates to:
  /// **'Clear All History?'**
  String get clear_all_history_title;

  /// No description provided for @clear_all_history_confirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all saved calculations?'**
  String get clear_all_history_confirm;

  /// No description provided for @copied_calculation.
  ///
  /// In en, this message translates to:
  /// **'Copied calculation to clipboard'**
  String get copied_calculation;

  /// No description provided for @no_calculations_recorded.
  ///
  /// In en, this message translates to:
  /// **'No calculations recorded yet.'**
  String get no_calculations_recorded;

  /// No description provided for @filter_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filter_all;

  /// No description provided for @filter_amount_of_land.
  ///
  /// In en, this message translates to:
  /// **'Amount of Land'**
  String get filter_amount_of_land;

  /// No description provided for @filter_conversion.
  ///
  /// In en, this message translates to:
  /// **'Conversion'**
  String get filter_conversion;

  /// No description provided for @filter_side_calculation.
  ///
  /// In en, this message translates to:
  /// **'Side Calculation'**
  String get filter_side_calculation;

  /// No description provided for @could_not_open_link.
  ///
  /// In en, this message translates to:
  /// **'Could not open link'**
  String get could_not_open_link;

  /// No description provided for @no_email_client.
  ///
  /// In en, this message translates to:
  /// **'No email client application found'**
  String get no_email_client;

  /// No description provided for @facebook_channel.
  ///
  /// In en, this message translates to:
  /// **'Facebook Channel'**
  String get facebook_channel;

  /// No description provided for @join_community_group.
  ///
  /// In en, this message translates to:
  /// **'Join our community group'**
  String get join_community_group;

  /// No description provided for @github_developer_profile.
  ///
  /// In en, this message translates to:
  /// **'GitHub Developer Profile'**
  String get github_developer_profile;

  /// No description provided for @check_open_source.
  ///
  /// In en, this message translates to:
  /// **'Check open-source repositories'**
  String get check_open_source;

  /// No description provided for @formula_and_steps.
  ///
  /// In en, this message translates to:
  /// **'Formula & Steps'**
  String get formula_and_steps;

  /// No description provided for @formula_and_calculation.
  ///
  /// In en, this message translates to:
  /// **'Formula & Calculation'**
  String get formula_and_calculation;

  /// No description provided for @other_land_units_equivalent.
  ///
  /// In en, this message translates to:
  /// **'Other Land Units Equivalent'**
  String get other_land_units_equivalent;

  /// No description provided for @converted_land_units.
  ///
  /// In en, this message translates to:
  /// **'Converted Land Units'**
  String get converted_land_units;

  /// No description provided for @in_other_units.
  ///
  /// In en, this message translates to:
  /// **'In Other Units'**
  String get in_other_units;

  /// No description provided for @in_other_linear_units.
  ///
  /// In en, this message translates to:
  /// **'In Other Linear Units'**
  String get in_other_linear_units;

  /// No description provided for @land_area_conversion_title.
  ///
  /// In en, this message translates to:
  /// **'Land Area Conversion'**
  String get land_area_conversion_title;

  /// No description provided for @converted_from.
  ///
  /// In en, this message translates to:
  /// **'Converted From'**
  String get converted_from;

  /// No description provided for @converted_into_other_units.
  ///
  /// In en, this message translates to:
  /// **'Converted into other {count} units'**
  String converted_into_other_units(int count);

  /// No description provided for @converted_length.
  ///
  /// In en, this message translates to:
  /// **'Converted Length'**
  String get converted_length;

  /// No description provided for @linear_conversion_result.
  ///
  /// In en, this message translates to:
  /// **'Linear Conversion Result'**
  String get linear_conversion_result;

  /// No description provided for @second_side_result.
  ///
  /// In en, this message translates to:
  /// **'Second Side Result'**
  String get second_side_result;

  /// No description provided for @triangular_calculated_dimension.
  ///
  /// In en, this message translates to:
  /// **'Triangular Calculated Dimension'**
  String get triangular_calculated_dimension;

  /// No description provided for @circular_dimensions.
  ///
  /// In en, this message translates to:
  /// **'Circular Dimensions'**
  String get circular_dimensions;

  /// No description provided for @total_feet.
  ///
  /// In en, this message translates to:
  /// **'Total Feet'**
  String get total_feet;

  /// No description provided for @share_as_text.
  ///
  /// In en, this message translates to:
  /// **'Share as Text'**
  String get share_as_text;

  /// No description provided for @share_as_txt_file.
  ///
  /// In en, this message translates to:
  /// **'Share as .txt'**
  String get share_as_txt_file;

  /// No description provided for @color_emerald.
  ///
  /// In en, this message translates to:
  /// **'Emerald'**
  String get color_emerald;

  /// No description provided for @color_blossom.
  ///
  /// In en, this message translates to:
  /// **'Blossom'**
  String get color_blossom;

  /// No description provided for @color_ocean.
  ///
  /// In en, this message translates to:
  /// **'Ocean'**
  String get color_ocean;

  /// No description provided for @color_amber.
  ///
  /// In en, this message translates to:
  /// **'Amber'**
  String get color_amber;

  /// No description provided for @color_coral.
  ///
  /// In en, this message translates to:
  /// **'Coral'**
  String get color_coral;

  /// No description provided for @history_title_circular_plot.
  ///
  /// In en, this message translates to:
  /// **'Circular Plot'**
  String get history_title_circular_plot;

  /// No description provided for @history_title_height_based_triangle.
  ///
  /// In en, this message translates to:
  /// **'Triangle (Height-Based)'**
  String get history_title_height_based_triangle;

  /// No description provided for @history_title_rectangular_plot.
  ///
  /// In en, this message translates to:
  /// **'Rectangular Plot'**
  String get history_title_rectangular_plot;

  /// No description provided for @history_title_scalene_plot.
  ///
  /// In en, this message translates to:
  /// **'Scalene (4-Sided) Plot'**
  String get history_title_scalene_plot;

  /// No description provided for @history_title_heron_triangle.
  ///
  /// In en, this message translates to:
  /// **'Triangle (Heron)'**
  String get history_title_heron_triangle;

  /// No description provided for @history_title_square_plot.
  ///
  /// In en, this message translates to:
  /// **'Square Plot'**
  String get history_title_square_plot;

  /// No description provided for @history_title_circular_dimensions_calculation.
  ///
  /// In en, this message translates to:
  /// **'Circular Dimensions Calculation'**
  String get history_title_circular_dimensions_calculation;

  /// No description provided for @history_title_quadrilateral_side_calculation.
  ///
  /// In en, this message translates to:
  /// **'Quadrilateral Side Calculation'**
  String get history_title_quadrilateral_side_calculation;

  /// No description provided for @history_title_triangular_side_calculation.
  ///
  /// In en, this message translates to:
  /// **'Triangular Side Calculation'**
  String get history_title_triangular_side_calculation;

  /// No description provided for @history_title_linear_units_conversion.
  ///
  /// In en, this message translates to:
  /// **'Linear Units Conversion'**
  String get history_title_linear_units_conversion;

  /// No description provided for @result_title_triangular_height_based.
  ///
  /// In en, this message translates to:
  /// **'Triangular Land Area (Height-Based)'**
  String get result_title_triangular_height_based;

  /// No description provided for @result_title_rectangular_land_area.
  ///
  /// In en, this message translates to:
  /// **'Rectangular Land Area'**
  String get result_title_rectangular_land_area;

  /// No description provided for @result_title_scalene_land_area.
  ///
  /// In en, this message translates to:
  /// **'Scalene Land Area (Average Method)'**
  String get result_title_scalene_land_area;

  /// No description provided for @result_title_triangular_side_based.
  ///
  /// In en, this message translates to:
  /// **'Triangular Land Area (Side-Based)'**
  String get result_title_triangular_side_based;

  /// No description provided for @result_title_square_land_area.
  ///
  /// In en, this message translates to:
  /// **'Square Land Area'**
  String get result_title_square_land_area;

  /// No description provided for @first_length_unit.
  ///
  /// In en, this message translates to:
  /// **'First Length ({unit})'**
  String first_length_unit(String unit);

  /// No description provided for @second_length_unit.
  ///
  /// In en, this message translates to:
  /// **'Second Length ({unit})'**
  String second_length_unit(String unit);

  /// No description provided for @first_width_unit.
  ///
  /// In en, this message translates to:
  /// **'First Width ({unit})'**
  String first_width_unit(String unit);

  /// No description provided for @second_width_unit.
  ///
  /// In en, this message translates to:
  /// **'Second Width ({unit})'**
  String second_width_unit(String unit);

  /// No description provided for @history_abbr_l.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get history_abbr_l;

  /// No description provided for @history_abbr_w.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get history_abbr_w;

  /// No description provided for @history_abbr_l1.
  ///
  /// In en, this message translates to:
  /// **'L1'**
  String get history_abbr_l1;

  /// No description provided for @history_abbr_l2.
  ///
  /// In en, this message translates to:
  /// **'L2'**
  String get history_abbr_l2;

  /// No description provided for @history_abbr_w1.
  ///
  /// In en, this message translates to:
  /// **'W1'**
  String get history_abbr_w1;

  /// No description provided for @history_abbr_w2.
  ///
  /// In en, this message translates to:
  /// **'W2'**
  String get history_abbr_w2;

  /// No description provided for @history_abbr_a.
  ///
  /// In en, this message translates to:
  /// **'A'**
  String get history_abbr_a;

  /// No description provided for @history_abbr_b.
  ///
  /// In en, this message translates to:
  /// **'B'**
  String get history_abbr_b;

  /// No description provided for @history_abbr_c.
  ///
  /// In en, this message translates to:
  /// **'C'**
  String get history_abbr_c;

  /// No description provided for @history_label_given.
  ///
  /// In en, this message translates to:
  /// **'Given'**
  String get history_label_given;

  /// No description provided for @detail_area.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get detail_area;

  /// No description provided for @detail_avg_length.
  ///
  /// In en, this message translates to:
  /// **'Avg Length'**
  String get detail_avg_length;

  /// No description provided for @detail_avg_width.
  ///
  /// In en, this message translates to:
  /// **'Avg Width'**
  String get detail_avg_width;

  /// No description provided for @detail_side_a.
  ///
  /// In en, this message translates to:
  /// **'Side A'**
  String get detail_side_a;

  /// No description provided for @detail_side_b.
  ///
  /// In en, this message translates to:
  /// **'Side B'**
  String get detail_side_b;

  /// No description provided for @detail_side_c.
  ///
  /// In en, this message translates to:
  /// **'Side C'**
  String get detail_side_c;

  /// No description provided for @detail_calculated_side.
  ///
  /// In en, this message translates to:
  /// **'Calculated Side'**
  String get detail_calculated_side;

  /// No description provided for @detail_given_side.
  ///
  /// In en, this message translates to:
  /// **'Given Side'**
  String get detail_given_side;

  /// No description provided for @detail_from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get detail_from;

  /// No description provided for @detail_sq_feet.
  ///
  /// In en, this message translates to:
  /// **'Sq Feet'**
  String get detail_sq_feet;

  /// No description provided for @detail_meters.
  ///
  /// In en, this message translates to:
  /// **'Meters'**
  String get detail_meters;

  /// No description provided for @diameter.
  ///
  /// In en, this message translates to:
  /// **'Diameter'**
  String get diameter;

  /// No description provided for @circumference.
  ///
  /// In en, this message translates to:
  /// **'Circumference'**
  String get circumference;

  /// No description provided for @copied_value.
  ///
  /// In en, this message translates to:
  /// **'Copied: {value}'**
  String copied_value(String value);

  /// No description provided for @total_area_with_unit.
  ///
  /// In en, this message translates to:
  /// **'Total Area ({unit})'**
  String total_area_with_unit(String unit);

  /// No description provided for @total_feet_value.
  ///
  /// In en, this message translates to:
  /// **'(Total Feet = {value})'**
  String total_feet_value(String value);

  /// No description provided for @feet_total_value.
  ///
  /// In en, this message translates to:
  /// **'{value} Feet Total'**
  String feet_total_value(String value);

  /// No description provided for @linear_units_conversion.
  ///
  /// In en, this message translates to:
  /// **'Linear Units Conversion'**
  String get linear_units_conversion;

  /// No description provided for @total_feet_line.
  ///
  /// In en, this message translates to:
  /// **'Total Feet: {value} ft'**
  String total_feet_line(String value);

  /// No description provided for @share_title_result.
  ///
  /// In en, this message translates to:
  /// **'{title} - Result'**
  String share_title_result(String title);

  /// No description provided for @from_label.
  ///
  /// In en, this message translates to:
  /// **'From: {value}'**
  String from_label(String value);

  /// No description provided for @base_area.
  ///
  /// In en, this message translates to:
  /// **'Base Area: {value} sq ft'**
  String base_area(String value);

  /// No description provided for @total_square_feet.
  ///
  /// In en, this message translates to:
  /// **'Total Square Feet: {value} sq ft'**
  String total_square_feet(String value);

  /// No description provided for @equivalent_in_other_land_units.
  ///
  /// In en, this message translates to:
  /// **'Equivalent in Other Land Units:'**
  String get equivalent_in_other_land_units;

  /// No description provided for @converted_to_other_land_units.
  ///
  /// In en, this message translates to:
  /// **'Converted to Other Land Units:'**
  String get converted_to_other_land_units;

  /// No description provided for @calculated_with_app.
  ///
  /// In en, this message translates to:
  /// **'Calculated with Land Measurement App'**
  String get calculated_with_app;

  /// No description provided for @share_subject.
  ///
  /// In en, this message translates to:
  /// **'{title} - Land Measurement'**
  String share_subject(String title);

  /// No description provided for @result_copied_to_clipboard.
  ///
  /// In en, this message translates to:
  /// **'Result copied to clipboard!'**
  String get result_copied_to_clipboard;

  /// No description provided for @share_subject_file.
  ///
  /// In en, this message translates to:
  /// **'{title} - Land Measurement Result'**
  String share_subject_file(String title);

  /// No description provided for @share_file_text.
  ///
  /// In en, this message translates to:
  /// **'Calculation result from Land Measurement app'**
  String get share_file_text;

  /// No description provided for @file_share_failed_copied.
  ///
  /// In en, this message translates to:
  /// **'Could not open file share. Result copied to clipboard!'**
  String get file_share_failed_copied;

  /// No description provided for @share_result_options.
  ///
  /// In en, this message translates to:
  /// **'Share Result Options'**
  String get share_result_options;

  /// No description provided for @share_as_text_sub.
  ///
  /// In en, this message translates to:
  /// **'Send calculation summary directly as a text message'**
  String get share_as_text_sub;

  /// No description provided for @share_as_txt_file_option.
  ///
  /// In en, this message translates to:
  /// **'Share as .txt file'**
  String get share_as_txt_file_option;

  /// No description provided for @share_as_txt_file_sub.
  ///
  /// In en, this message translates to:
  /// **'Export formatted text document (.txt file)'**
  String get share_as_txt_file_sub;

  /// No description provided for @formula_side_by_side.
  ///
  /// In en, this message translates to:
  /// **'Side × Side = {a} ft × {b} ft = {result} sq ft'**
  String formula_side_by_side(String a, String b, String result);

  /// No description provided for @formula_length_by_width.
  ///
  /// In en, this message translates to:
  /// **'Length × Width = {a} ft × {b} ft = {result} sq ft'**
  String formula_length_by_width(String a, String b, String result);

  /// No description provided for @formula_average_method_title.
  ///
  /// In en, this message translates to:
  /// **'Average Method:'**
  String get formula_average_method_title;

  /// No description provided for @formula_avg_length.
  ///
  /// In en, this message translates to:
  /// **'Avg Length = ({a} + {b}) / 2 = {result} ft'**
  String formula_avg_length(String a, String b, String result);

  /// No description provided for @formula_avg_width.
  ///
  /// In en, this message translates to:
  /// **'Avg Width = ({a} + {b}) / 2 = {result} ft'**
  String formula_avg_width(String a, String b, String result);

  /// No description provided for @formula_area_equals.
  ///
  /// In en, this message translates to:
  /// **'Area = {a} × {b} = {result} sq ft'**
  String formula_area_equals(String a, String b, String result);

  /// No description provided for @formula_circular_area.
  ///
  /// In en, this message translates to:
  /// **'π × Radius² = 3.1416 × ({r} ft)² = {result} sq ft'**
  String formula_circular_area(String r, String result);

  /// No description provided for @formula_heron_title.
  ///
  /// In en, this message translates to:
  /// **'Heron\'s Formula:'**
  String get formula_heron_title;

  /// No description provided for @formula_semi_perimeter.
  ///
  /// In en, this message translates to:
  /// **'Semi-perimeter (s) = ({a} + {b} + {c}) / 2 = {s} ft'**
  String formula_semi_perimeter(String a, String b, String c, String s);

  /// No description provided for @formula_area_heron.
  ///
  /// In en, this message translates to:
  /// **'Area = √(s(s-a)(s-b)(s-c)) = {result} sq ft'**
  String formula_area_heron(String result);

  /// No description provided for @formula_triangle_height.
  ///
  /// In en, this message translates to:
  /// **'½ × Base × Height = 0.5 × {b} ft × {h} ft = {result} sq ft'**
  String formula_triangle_height(String b, String h, String result);

  /// No description provided for @formula_other_side.
  ///
  /// In en, this message translates to:
  /// **'Other Side = Area / First Side = {area} sq ft / {side} ft = {result} ft'**
  String formula_other_side(String area, String side, String result);

  /// No description provided for @formula_circular_radius.
  ///
  /// In en, this message translates to:
  /// **'Radius = √(Area / π) = √({area} / 3.1416) = {result} ft'**
  String formula_circular_radius(String area, String result);

  /// No description provided for @formula_missing_side.
  ///
  /// In en, this message translates to:
  /// **'Missing Side = (2 × Area) / Given Side = (2 × {area}) / {side} = {result} ft'**
  String formula_missing_side(String area, String side, String result);

  /// No description provided for @error_triangle_inequality.
  ///
  /// In en, this message translates to:
  /// **'The sum of any two sides must be strictly greater than the third side.'**
  String get error_triangle_inequality;

  /// No description provided for @error_first_side_positive.
  ///
  /// In en, this message translates to:
  /// **'First side must be greater than zero.'**
  String get error_first_side_positive;

  /// No description provided for @error_dimension_positive.
  ///
  /// In en, this message translates to:
  /// **'Given dimension must be greater than zero.'**
  String get error_dimension_positive;

  /// No description provided for @second_side_length_width.
  ///
  /// In en, this message translates to:
  /// **'Second Side (Length/Width)'**
  String get second_side_length_width;

  /// No description provided for @calculated_height_base.
  ///
  /// In en, this message translates to:
  /// **'Calculated Height / Base'**
  String get calculated_height_base;

  /// No description provided for @new_version_available_on_store.
  ///
  /// In en, this message translates to:
  /// **'New version available on the {store}.'**
  String new_version_available_on_store(String store);

  /// No description provided for @update_server_error.
  ///
  /// In en, this message translates to:
  /// **'Server responded with status code: {code}'**
  String update_server_error(String code);

  /// No description provided for @update_no_connection.
  ///
  /// In en, this message translates to:
  /// **'Unable to connect to {store}. Please check your internet connection.'**
  String update_no_connection(String store);

  /// No description provided for @update_connection_timeout.
  ///
  /// In en, this message translates to:
  /// **'Connection to {store} timed out. Please try again later.'**
  String update_connection_timeout(String store);

  /// No description provided for @update_release_title_play.
  ///
  /// In en, this message translates to:
  /// **'Version {version} on Google Play'**
  String update_release_title_play(String version);

  /// No description provided for @update_newer_version_available.
  ///
  /// In en, this message translates to:
  /// **'A newer version ({version}) is available on {store}.'**
  String update_newer_version_available(String version, String store);

  /// No description provided for @update_unexpected_error.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while checking for updates. Please try again later.'**
  String get update_unexpected_error;

  /// No description provided for @number_error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get number_error;

  /// No description provided for @calculation_error.
  ///
  /// In en, this message translates to:
  /// **'The calculation could not be completed. Please check your input.'**
  String get calculation_error;

  /// No description provided for @default_language_display.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get default_language_display;

  /// No description provided for @unit_inch.
  ///
  /// In en, this message translates to:
  /// **'Inch'**
  String get unit_inch;

  /// No description provided for @unit_foot.
  ///
  /// In en, this message translates to:
  /// **'Foot'**
  String get unit_foot;

  /// No description provided for @unit_yard.
  ///
  /// In en, this message translates to:
  /// **'Yard'**
  String get unit_yard;

  /// No description provided for @unit_cubit.
  ///
  /// In en, this message translates to:
  /// **'Cubit'**
  String get unit_cubit;

  /// No description provided for @unit_meter.
  ///
  /// In en, this message translates to:
  /// **'Meter'**
  String get unit_meter;

  /// No description provided for @unit_centimeter.
  ///
  /// In en, this message translates to:
  /// **'Centimeter'**
  String get unit_centimeter;

  /// No description provided for @unit_millimeter.
  ///
  /// In en, this message translates to:
  /// **'Millimeter'**
  String get unit_millimeter;

  /// No description provided for @unit_shotok.
  ///
  /// In en, this message translates to:
  /// **'Shotok'**
  String get unit_shotok;

  /// No description provided for @unit_katha.
  ///
  /// In en, this message translates to:
  /// **'Katha'**
  String get unit_katha;

  /// No description provided for @unit_bigha.
  ///
  /// In en, this message translates to:
  /// **'Bigha'**
  String get unit_bigha;

  /// No description provided for @unit_square_feet.
  ///
  /// In en, this message translates to:
  /// **'Square Feet'**
  String get unit_square_feet;

  /// No description provided for @unit_square_meter.
  ///
  /// In en, this message translates to:
  /// **'Square Meter'**
  String get unit_square_meter;

  /// No description provided for @unit_acre.
  ///
  /// In en, this message translates to:
  /// **'Acre'**
  String get unit_acre;

  /// No description provided for @unit_hectare.
  ///
  /// In en, this message translates to:
  /// **'Hectare'**
  String get unit_hectare;

  /// No description provided for @unit_kora.
  ///
  /// In en, this message translates to:
  /// **'Kora'**
  String get unit_kora;

  /// No description provided for @unit_joistho.
  ///
  /// In en, this message translates to:
  /// **'Joistho'**
  String get unit_joistho;

  /// No description provided for @unit_kani.
  ///
  /// In en, this message translates to:
  /// **'Kani'**
  String get unit_kani;

  /// No description provided for @inputs_label.
  ///
  /// In en, this message translates to:
  /// **'Inputs:'**
  String get inputs_label;

  /// No description provided for @follow_community.
  ///
  /// In en, this message translates to:
  /// **'Follow our community channels to receive announcements and release logs.'**
  String get follow_community;

  /// No description provided for @unable_to_contact_store.
  ///
  /// In en, this message translates to:
  /// **'Unable to contact {store}. Please check your internet connection.'**
  String unable_to_contact_store(String store);

  /// No description provided for @your_app_up_to_date.
  ///
  /// In en, this message translates to:
  /// **'Your App Is Up To Date!'**
  String get your_app_up_to_date;

  /// No description provided for @installed_version.
  ///
  /// In en, this message translates to:
  /// **'Installed version: v{version} (Build {build})\nNo newer updates found on {store}.'**
  String installed_version(String version, String build, String store);

  /// No description provided for @color_emerald_active.
  ///
  /// In en, this message translates to:
  /// **'Emerald Active'**
  String get color_emerald_active;

  /// No description provided for @color_blossom_active.
  ///
  /// In en, this message translates to:
  /// **'Blossom Active'**
  String get color_blossom_active;

  /// No description provided for @color_ocean_active.
  ///
  /// In en, this message translates to:
  /// **'Ocean Active'**
  String get color_ocean_active;

  /// No description provided for @color_amber_active.
  ///
  /// In en, this message translates to:
  /// **'Amber Active'**
  String get color_amber_active;

  /// No description provided for @color_coral_active.
  ///
  /// In en, this message translates to:
  /// **'Coral Active'**
  String get color_coral_active;

  /// No description provided for @color_dynamic_active.
  ///
  /// In en, this message translates to:
  /// **'Dynamic Active'**
  String get color_dynamic_active;

  /// No description provided for @color_pink_active.
  ///
  /// In en, this message translates to:
  /// **'Pink Active'**
  String get color_pink_active;

  /// No description provided for @cat_custom_settings.
  ///
  /// In en, this message translates to:
  /// **'Custom settings'**
  String get cat_custom_settings;

  /// No description provided for @unit_customization.
  ///
  /// In en, this message translates to:
  /// **'Unit customization'**
  String get unit_customization;

  /// No description provided for @unit_customization_sub.
  ///
  /// In en, this message translates to:
  /// **'Customize Kora, Joistho & Kani values'**
  String get unit_customization_sub;

  /// No description provided for @unit_customization_info.
  ///
  /// In en, this message translates to:
  /// **'Set custom values for Kora, Joistho, and Kani using any area unit. Changes apply immediately to all calculations.'**
  String get unit_customization_info;

  /// No description provided for @value_of_one_unit.
  ///
  /// In en, this message translates to:
  /// **'Value of 1 {unit}'**
  String value_of_one_unit(String unit);

  /// No description provided for @default_value_label.
  ///
  /// In en, this message translates to:
  /// **'Default: {value}'**
  String default_value_label(String value);

  /// No description provided for @custom_badge.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom_badge;

  /// No description provided for @apply_changes.
  ///
  /// In en, this message translates to:
  /// **'Apply Changes'**
  String get apply_changes;

  /// No description provided for @reset_to_defaults.
  ///
  /// In en, this message translates to:
  /// **'Reset to defaults'**
  String get reset_to_defaults;

  /// No description provided for @custom_units_applied.
  ///
  /// In en, this message translates to:
  /// **'Unit values updated and applied immediately'**
  String get custom_units_applied;

  /// No description provided for @custom_units_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset to default unit values'**
  String get custom_units_reset;

  /// No description provided for @please_enter_valid_unit_value.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid positive value for {unit}'**
  String please_enter_valid_unit_value(String unit);

  /// No description provided for @enter_value.
  ///
  /// In en, this message translates to:
  /// **'Enter value'**
  String get enter_value;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['bn', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
