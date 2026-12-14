// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get app_name => 'Land Measurement';

  @override
  String get app_subtitle =>
      'Professional Land Measurement & Surveying Calculator';

  @override
  String get home => 'Home';

  @override
  String get settings => 'Settings';

  @override
  String get history => 'History';

  @override
  String get search_hint => 'Search tools, shapes, conversions...';

  @override
  String get reset_app => 'Reset App';

  @override
  String get app_data_refreshed => 'App data refreshed';

  @override
  String get recent_calculations => 'Recent Calculations';

  @override
  String get see_all => 'See All';

  @override
  String get no_history => 'No calculations saved yet';

  @override
  String get clear_history => 'Clear History';

  @override
  String get no_results_found => 'No results found';

  @override
  String no_calculations_matching(String query) {
    return 'No calculations or tools matching \"$query\"';
  }

  @override
  String get clear_search => 'Clear search';

  @override
  String get cat_all => 'All';

  @override
  String get cat_amount_of_land => 'Area calculation';

  @override
  String get cat_side_calculation => 'Side calculation';

  @override
  String get cat_conversion => 'Conversion';

  @override
  String get quadrilateral => 'Quadrilateral';

  @override
  String get quadrilateral_sub => 'Rectangular, Square, Scalene menu';

  @override
  String get rectangular => 'Rectangular';

  @override
  String get rectangular_sub => 'Length × Width calculation';

  @override
  String get square => 'Square';

  @override
  String get square_sub => 'Side × Side calculation';

  @override
  String get scalene => 'Scalene';

  @override
  String get scalene_sub => 'Average method (4 sides)';

  @override
  String get circular => 'Circular';

  @override
  String get circular_sub => 'Radius based circular plot';

  @override
  String get triangular => 'Triangular';

  @override
  String get triangular_sub => 'Side-based & Height-based menu';

  @override
  String get side_based => 'Side-based';

  @override
  String get height_based => 'Height-based';

  @override
  String get side_based_triangle => 'Side-based Triangle';

  @override
  String get side_based_triangle_sub => 'Heron\'s formula (3 sides)';

  @override
  String get height_based_triangle => 'Height-based Triangle';

  @override
  String get height_based_triangle_sub => '0.5 × Base × Height';

  @override
  String get land_area => 'Land area';

  @override
  String get land_area_sub => 'Shotok, Katha, Bigha, Acre, Sq Ft, Sq M...';

  @override
  String get linear_units => 'Linear units';

  @override
  String get linear_units_sub => 'Foot, Inch, Meter, Yard, Cubit, CM, MM...';

  @override
  String get quadrilateral_side_sub => 'Length / Width from Area';

  @override
  String get circular_side_sub => 'Radius / Diameter from Area';

  @override
  String get triangular_side_sub => 'Base / Height from Area';

  @override
  String get appearance => 'Appearance';

  @override
  String get style => 'Style';

  @override
  String get style_sub => 'Theme mode • Color palette • AMOLED';

  @override
  String get select_language => 'Select language';

  @override
  String get select_language_sub => 'Choose app display language';

  @override
  String get language_system => 'Default';

  @override
  String get language_en => 'English';

  @override
  String get language_bn => 'বাংলা (Bangla)';

  @override
  String get app_intro => 'App Intro';

  @override
  String get app_intro_sub => 'View welcome guide & language selection';

  @override
  String get about => 'About';

  @override
  String get developed_by => 'Developed by';

  @override
  String get developer_name => 'Shafiqul Islam Shamim';

  @override
  String get news_and_updates => 'News & Updates';

  @override
  String get news_and_updates_sub => 'Follow Facebook and GitHub channels';

  @override
  String get check_for_updates => 'Check for updates';

  @override
  String get check_for_updates_sub =>
      'Check for updates on Play Store / App Store';

  @override
  String get version => 'Version';

  @override
  String get privacy_policy => 'Privacy policy';

  @override
  String get privacy_policy_sub => 'Privacy policy • Terms & conditions';

  @override
  String get support => 'Support';

  @override
  String get rate_us => 'Rate us';

  @override
  String get rate_us_sub => 'Every star makes us better';

  @override
  String get try_more_apps => 'Try more apps';

  @override
  String get try_more_apps_sub => 'Try more amazing apps from us';

  @override
  String get feedback => 'Feedback';

  @override
  String get feedback_sub => 'Tell us how we can improve';

  @override
  String get style_settings => 'Style Settings';

  @override
  String get accents_and_schemes => 'Accents & Schemes';

  @override
  String get dynamic_color_default => 'Dynamic Color Theme (Default)';

  @override
  String get pink_color_default => 'Crimson-Red Color Theme (Default)';

  @override
  String get dynamic_theme_sub => 'Adaptive Android system theme';

  @override
  String get fallback_theme_sub =>
      'Default Crimson-Red theme (dynamic color unavailable)';

  @override
  String get preferred_theme_mode => 'Preferred Theme Mode';

  @override
  String get theme_system => 'System';

  @override
  String get theme_light => 'Light';

  @override
  String get theme_dark => 'Dark';

  @override
  String get display_options => 'Display Options';

  @override
  String get amoled_black_mode => 'AMOLED Black Mode';

  @override
  String get amoled_sub => 'Uses pitch-black background to save battery';

  @override
  String get welcome_headline => 'Welcome to Land Measurement';

  @override
  String get welcome_summary =>
      'Accurate & Reliable Modern Land Measurement Solution';

  @override
  String get get_started => 'Get Started';

  @override
  String get lang_default => 'Default';

  @override
  String get lang_bangla => 'Bangla';

  @override
  String get lang_english => 'English';

  @override
  String get checking_for_updates => 'Checking for Updates...';

  @override
  String get connecting_to_store => 'Connecting to Play Store / App Store...';

  @override
  String get new_update_available => 'New Update Available!';

  @override
  String new_update_on_store(String store) {
    return 'New Update on $store!';
  }

  @override
  String version_available_on(String version, String store) {
    return 'Version v$version is now available on $store.';
  }

  @override
  String current_installed(String version, int build) {
    return 'Current installed: v$version (Build $build)';
  }

  @override
  String get whats_new => 'What\'s New:';

  @override
  String get update_now => 'Update Now';

  @override
  String update_on_store(String store) {
    return 'Update on $store';
  }

  @override
  String get later => 'Later';

  @override
  String get update_check_failed => 'Update Check Failed';

  @override
  String get app_up_to_date => 'Your App Is Up To Date!';

  @override
  String no_updates_found(String store) {
    return 'No newer updates found on $store.';
  }

  @override
  String get awesome => 'Awesome';

  @override
  String get close => 'Close';

  @override
  String get retry => 'Retry';

  @override
  String get calculate => 'Calculate';

  @override
  String get clear => 'Clear';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get copied => 'Copied to clipboard';

  @override
  String get share => 'Share';

  @override
  String get result => 'Result';

  @override
  String get total_area => 'Total Area';

  @override
  String get length => 'Length';

  @override
  String get width => 'Width';

  @override
  String get height => 'Height';

  @override
  String get base => 'Base';

  @override
  String get radius => 'Radius';

  @override
  String get side => 'Side';

  @override
  String get reset => 'Reset';

  @override
  String get convert => 'Convert';

  @override
  String get cancel => 'Cancel';

  @override
  String get amount => 'Amount';

  @override
  String get feet => 'Feet';

  @override
  String get inch_if_any => 'Inch(if any) (0-11)';

  @override
  String get enter_value_length => 'Enter value (length)';

  @override
  String get first_side => 'First side';

  @override
  String get second_side => 'Second side';

  @override
  String get third_side => 'Third side';

  @override
  String get base_or_height => 'Base or height';

  @override
  String get amount_of_land_input => 'Amount of land';

  @override
  String get first_length_foot => 'First Length (Foot)';

  @override
  String get second_length_foot => 'Second Length (Foot)';

  @override
  String get first_width_foot => 'First Width (Foot)';

  @override
  String get second_width_foot => 'Second Width (Foot)';

  @override
  String get please_enter_valid_radius => 'Please enter a valid radius';

  @override
  String get please_enter_valid_length_width =>
      'Please enter valid length and width';

  @override
  String get please_enter_valid_length => 'Please enter a valid length';

  @override
  String get please_enter_valid_lengths_widths =>
      'Please enter valid lengths and widths';

  @override
  String get please_enter_valid_sides =>
      'Please enter valid lengths for all three sides';

  @override
  String get please_enter_valid_base_height =>
      'Please enter valid base and height values';

  @override
  String get please_enter_valid_amount => 'Please enter a valid amount';

  @override
  String get please_enter_valid_amount_of_land =>
      'Please enter a valid amount of land';

  @override
  String get please_enter_valid_first_side => 'Please enter a valid first side';

  @override
  String get please_enter_valid_base_or_height =>
      'Please enter a valid base or height';

  @override
  String get calculation_history => 'Calculation History';

  @override
  String get clear_all_history_title => 'Clear All History?';

  @override
  String get clear_all_history_confirm =>
      'Are you sure you want to delete all saved calculations?';

  @override
  String get copied_calculation => 'Copied calculation to clipboard';

  @override
  String get no_calculations_recorded => 'No calculations recorded yet.';

  @override
  String get filter_all => 'All';

  @override
  String get filter_amount_of_land => 'Amount of Land';

  @override
  String get filter_conversion => 'Conversion';

  @override
  String get filter_side_calculation => 'Side Calculation';

  @override
  String get could_not_open_link => 'Could not open link';

  @override
  String get no_email_client => 'No email client application found';

  @override
  String get facebook_channel => 'Facebook Channel';

  @override
  String get join_community_group => 'Join our community group';

  @override
  String get github_developer_profile => 'GitHub Developer Profile';

  @override
  String get check_open_source => 'Check open-source repositories';

  @override
  String get formula_and_steps => 'Formula & Steps';

  @override
  String get formula_and_calculation => 'Formula & Calculation';

  @override
  String get other_land_units_equivalent => 'Other Land Units Equivalent';

  @override
  String get converted_land_units => 'Converted Land Units';

  @override
  String get in_other_units => 'In Other Units';

  @override
  String get in_other_linear_units => 'In Other Linear Units';

  @override
  String get land_area_conversion_title => 'Land Area Conversion';

  @override
  String get converted_from => 'Converted From';

  @override
  String converted_into_other_units(int count) {
    return 'Converted into other $count units';
  }

  @override
  String get converted_length => 'Converted Length';

  @override
  String get linear_conversion_result => 'Linear Conversion Result';

  @override
  String get second_side_result => 'Second Side Result';

  @override
  String get triangular_calculated_dimension =>
      'Triangular Calculated Dimension';

  @override
  String get circular_dimensions => 'Circular Dimensions';

  @override
  String get total_feet => 'Total Feet';

  @override
  String get share_as_text => 'Share as Text';

  @override
  String get share_as_txt_file => 'Share as .txt';

  @override
  String get color_emerald => 'Emerald';

  @override
  String get color_blossom => 'Blossom';

  @override
  String get color_ocean => 'Ocean';

  @override
  String get color_amber => 'Amber';

  @override
  String get color_coral => 'Coral';

  @override
  String get history_title_circular_plot => 'Circular Plot';

  @override
  String get history_title_height_based_triangle => 'Triangle (Height-Based)';

  @override
  String get history_title_rectangular_plot => 'Rectangular Plot';

  @override
  String get history_title_scalene_plot => 'Scalene (4-Sided) Plot';

  @override
  String get history_title_heron_triangle => 'Triangle (Heron)';

  @override
  String get history_title_square_plot => 'Square Plot';

  @override
  String get history_title_circular_dimensions_calculation =>
      'Circular Dimensions Calculation';

  @override
  String get history_title_quadrilateral_side_calculation =>
      'Quadrilateral Side Calculation';

  @override
  String get history_title_triangular_side_calculation =>
      'Triangular Side Calculation';

  @override
  String get history_title_linear_units_conversion => 'Linear Units Conversion';

  @override
  String get result_title_triangular_height_based =>
      'Triangular Land Area (Height-Based)';

  @override
  String get result_title_rectangular_land_area => 'Rectangular Land Area';

  @override
  String get result_title_scalene_land_area =>
      'Scalene Land Area (Average Method)';

  @override
  String get result_title_triangular_side_based =>
      'Triangular Land Area (Side-Based)';

  @override
  String get result_title_square_land_area => 'Square Land Area';

  @override
  String first_length_unit(String unit) {
    return 'First Length ($unit)';
  }

  @override
  String second_length_unit(String unit) {
    return 'Second Length ($unit)';
  }

  @override
  String first_width_unit(String unit) {
    return 'First Width ($unit)';
  }

  @override
  String second_width_unit(String unit) {
    return 'Second Width ($unit)';
  }

  @override
  String get history_abbr_l => 'L';

  @override
  String get history_abbr_w => 'W';

  @override
  String get history_abbr_l1 => 'L1';

  @override
  String get history_abbr_l2 => 'L2';

  @override
  String get history_abbr_w1 => 'W1';

  @override
  String get history_abbr_w2 => 'W2';

  @override
  String get history_abbr_a => 'A';

  @override
  String get history_abbr_b => 'B';

  @override
  String get history_abbr_c => 'C';

  @override
  String get history_label_given => 'Given';

  @override
  String get detail_area => 'Area';

  @override
  String get detail_avg_length => 'Avg Length';

  @override
  String get detail_avg_width => 'Avg Width';

  @override
  String get detail_side_a => 'Side A';

  @override
  String get detail_side_b => 'Side B';

  @override
  String get detail_side_c => 'Side C';

  @override
  String get detail_calculated_side => 'Calculated Side';

  @override
  String get detail_given_side => 'Given Side';

  @override
  String get detail_from => 'From';

  @override
  String get detail_sq_feet => 'Sq Feet';

  @override
  String get detail_meters => 'Meters';

  @override
  String get diameter => 'Diameter';

  @override
  String get circumference => 'Circumference';

  @override
  String copied_value(String value) {
    return 'Copied: $value';
  }

  @override
  String total_area_with_unit(String unit) {
    return 'Total Area ($unit)';
  }

  @override
  String total_feet_value(String value) {
    return '(Total Feet = $value)';
  }

  @override
  String feet_total_value(String value) {
    return '$value Feet Total';
  }

  @override
  String get linear_units_conversion => 'Linear Units Conversion';

  @override
  String total_feet_line(String value) {
    return 'Total Feet: $value ft';
  }

  @override
  String share_title_result(String title) {
    return '$title - Result';
  }

  @override
  String from_label(String value) {
    return 'From: $value';
  }

  @override
  String base_area(String value) {
    return 'Base Area: $value sq ft';
  }

  @override
  String total_square_feet(String value) {
    return 'Total Square Feet: $value sq ft';
  }

  @override
  String get equivalent_in_other_land_units =>
      'Equivalent in Other Land Units:';

  @override
  String get converted_to_other_land_units => 'Converted to Other Land Units:';

  @override
  String get calculated_with_app => 'Calculated with Land Measurement App';

  @override
  String share_subject(String title) {
    return '$title - Land Measurement';
  }

  @override
  String get result_copied_to_clipboard => 'Result copied to clipboard!';

  @override
  String share_subject_file(String title) {
    return '$title - Land Measurement Result';
  }

  @override
  String get share_file_text => 'Calculation result from Land Measurement app';

  @override
  String get file_share_failed_copied =>
      'Could not open file share. Result copied to clipboard!';

  @override
  String get share_result_options => 'Share Result Options';

  @override
  String get share_as_text_sub =>
      'Send calculation summary directly as a text message';

  @override
  String get share_as_txt_file_option => 'Share as .txt file';

  @override
  String get share_as_txt_file_sub =>
      'Export formatted text document (.txt file)';

  @override
  String formula_side_by_side(String a, String b, String result) {
    return 'Side × Side = $a ft × $b ft = $result sq ft';
  }

  @override
  String formula_length_by_width(String a, String b, String result) {
    return 'Length × Width = $a ft × $b ft = $result sq ft';
  }

  @override
  String get formula_average_method_title => 'Average Method:';

  @override
  String formula_avg_length(String a, String b, String result) {
    return 'Avg Length = ($a + $b) / 2 = $result ft';
  }

  @override
  String formula_avg_width(String a, String b, String result) {
    return 'Avg Width = ($a + $b) / 2 = $result ft';
  }

  @override
  String formula_area_equals(String a, String b, String result) {
    return 'Area = $a × $b = $result sq ft';
  }

  @override
  String formula_circular_area(String r, String result) {
    return 'π × Radius² = 3.1416 × ($r ft)² = $result sq ft';
  }

  @override
  String get formula_heron_title => 'Heron\'s Formula:';

  @override
  String formula_semi_perimeter(String a, String b, String c, String s) {
    return 'Semi-perimeter (s) = ($a + $b + $c) / 2 = $s ft';
  }

  @override
  String formula_area_heron(String result) {
    return 'Area = √(s(s-a)(s-b)(s-c)) = $result sq ft';
  }

  @override
  String formula_triangle_height(String b, String h, String result) {
    return '½ × Base × Height = 0.5 × $b ft × $h ft = $result sq ft';
  }

  @override
  String formula_other_side(String area, String side, String result) {
    return 'Other Side = Area / First Side = $area sq ft / $side ft = $result ft';
  }

  @override
  String formula_circular_radius(String area, String result) {
    return 'Radius = √(Area / π) = √($area / 3.1416) = $result ft';
  }

  @override
  String formula_missing_side(String area, String side, String result) {
    return 'Missing Side = (2 × Area) / Given Side = (2 × $area) / $side = $result ft';
  }

  @override
  String get error_triangle_inequality =>
      'The sum of any two sides must be strictly greater than the third side.';

  @override
  String get error_first_side_positive =>
      'First side must be greater than zero.';

  @override
  String get error_dimension_positive =>
      'Given dimension must be greater than zero.';

  @override
  String get second_side_length_width => 'Second Side (Length/Width)';

  @override
  String get calculated_height_base => 'Calculated Height / Base';

  @override
  String new_version_available_on_store(String store) {
    return 'New version available on the $store.';
  }

  @override
  String update_server_error(String code) {
    return 'Server responded with status code: $code';
  }

  @override
  String update_no_connection(String store) {
    return 'Unable to connect to $store. Please check your internet connection.';
  }

  @override
  String update_connection_timeout(String store) {
    return 'Connection to $store timed out. Please try again later.';
  }

  @override
  String update_release_title_play(String version) {
    return 'Version $version on Google Play';
  }

  @override
  String update_newer_version_available(String version, String store) {
    return 'A newer version ($version) is available on $store.';
  }

  @override
  String get update_unexpected_error =>
      'Something went wrong while checking for updates. Please try again later.';

  @override
  String get number_error => 'Error';

  @override
  String get calculation_error =>
      'The calculation could not be completed. Please check your input.';

  @override
  String get default_language_display => 'Default';

  @override
  String get unit_inch => 'Inch';

  @override
  String get unit_foot => 'Foot';

  @override
  String get unit_yard => 'Yard';

  @override
  String get unit_cubit => 'Cubit';

  @override
  String get unit_meter => 'Meter';

  @override
  String get unit_centimeter => 'Centimeter';

  @override
  String get unit_millimeter => 'Millimeter';

  @override
  String get unit_shotok => 'Shotok';

  @override
  String get unit_katha => 'Katha';

  @override
  String get unit_bigha => 'Bigha';

  @override
  String get unit_square_feet => 'Square Feet';

  @override
  String get unit_square_meter => 'Square Meter';

  @override
  String get unit_acre => 'Acre';

  @override
  String get unit_hectare => 'Hectare';

  @override
  String get unit_kora => 'Kora';

  @override
  String get unit_joistho => 'Joistho';

  @override
  String get unit_kani => 'Kani';

  @override
  String get inputs_label => 'Inputs:';

  @override
  String get follow_community =>
      'Follow our community channels to receive announcements and release logs.';

  @override
  String unable_to_contact_store(String store) {
    return 'Unable to contact $store. Please check your internet connection.';
  }

  @override
  String get your_app_up_to_date => 'Your App Is Up To Date!';

  @override
  String installed_version(String version, String build, String store) {
    return 'Installed version: v$version (Build $build)\nNo newer updates found on $store.';
  }

  @override
  String get color_emerald_active => 'Emerald Active';

  @override
  String get color_blossom_active => 'Blossom Active';

  @override
  String get color_ocean_active => 'Ocean Active';

  @override
  String get color_amber_active => 'Amber Active';

  @override
  String get color_coral_active => 'Coral Active';

  @override
  String get color_dynamic_active => 'Dynamic Active';

  @override
  String get color_pink_active => 'Pink Active';

  @override
  String get cat_custom_settings => 'Custom settings';

  @override
  String get unit_customization => 'Unit customization';

  @override
  String get unit_customization_sub => 'Customize Kora, Joistho & Kani values';

  @override
  String get unit_customization_info =>
      'Set custom values for Kora, Joistho, and Kani using any area unit. Changes apply immediately to all calculations.';

  @override
  String value_of_one_unit(String unit) {
    return 'Value of 1 $unit';
  }

  @override
  String default_value_label(String value) {
    return 'Default: $value';
  }

  @override
  String get custom_badge => 'Custom';

  @override
  String get apply_changes => 'Apply Changes';

  @override
  String get reset_to_defaults => 'Reset to defaults';

  @override
  String get custom_units_applied =>
      'Unit values updated and applied immediately';

  @override
  String get custom_units_reset => 'Reset to default unit values';

  @override
  String please_enter_valid_unit_value(String unit) {
    return 'Please enter a valid positive value for $unit';
  }

  @override
  String get enter_value => 'Enter value';
}
