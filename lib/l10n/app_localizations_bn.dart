// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get app_name => 'জমি পরিমাপ';

  @override
  String get app_subtitle =>
      'নির্ভরযোগ্য ডিজিটাল জমি পরিমাপ ও সার্ভেয়ার ক্যালকুলেটর';

  @override
  String get home => 'হোম';

  @override
  String get settings => 'সেটিংস';

  @override
  String get history => 'ইতিহাস';

  @override
  String get search_hint => 'পরিমাপ, আকৃতি, বা একক খুঁজুন...';

  @override
  String get reset_app => 'অ্যাপ রিসেট';

  @override
  String get app_data_refreshed => 'অ্যাপ ডেটা রিফ্রেশ করা হয়েছে';

  @override
  String get recent_calculations => 'সাম্প্রতিক হিসাবসমূহ';

  @override
  String get see_all => 'সব দেখুন';

  @override
  String get no_history => 'এখনও কোনো হিসাব সংরক্ষিত নেই';

  @override
  String get clear_history => 'ইতিহাস মুছুন';

  @override
  String get no_results_found => 'কোনো ফলাফল পাওয়া যায়নি';

  @override
  String no_calculations_matching(String query) {
    return '\"$query\" এর সাথে মিলে এমন কোনো হিসাব বা টুল পাওয়া যায়নি';
  }

  @override
  String get clear_search => 'অনুসন্ধান মুছুন';

  @override
  String get cat_all => 'সকল';

  @override
  String get cat_amount_of_land => 'জমির পরিমাণ';

  @override
  String get cat_side_calculation => 'বাহু নির্ণয়';

  @override
  String get cat_conversion => 'একক রূপান্তর';

  @override
  String get quadrilateral => 'চতুর্ভুজাকার জমি';

  @override
  String get quadrilateral_sub => 'আয়তাকার, বর্গাকার ও বিষমবাহু জমি';

  @override
  String get rectangular => 'আয়তাকার জমি';

  @override
  String get rectangular_sub => 'দৈর্ঘ্য × প্রস্থ পদ্ধতি';

  @override
  String get square => 'বর্গাকার জমি';

  @override
  String get square_sub => 'বাহু × বাহু পদ্ধতি';

  @override
  String get scalene => 'বিষমবাহু জমি';

  @override
  String get scalene_sub => 'গড় পদ্ধতি (চার বাহুর হিসাব)';

  @override
  String get circular => 'বৃত্তাকার জমি';

  @override
  String get circular_sub => 'ব্যাসার্ধ ভিত্তিক বৃত্তাকার জমি';

  @override
  String get triangular => 'ত্রিভুজাকার জমি';

  @override
  String get triangular_sub => 'তিন বাহু ও উচ্চতা ভিত্তিক মেনু';

  @override
  String get side_based => 'তিন বাহুভিত্তিক';

  @override
  String get height_based => 'উচ্চতাভিত্তিক';

  @override
  String get side_based_triangle => 'তিন বাহুভিত্তিক ত্রিভুজ';

  @override
  String get side_based_triangle_sub => 'হেরনের সূত্র (তিন বাহুর মান)';

  @override
  String get height_based_triangle => 'উচ্চতাভিত্তিক ত্রিভুজ';

  @override
  String get height_based_triangle_sub => '০.৫ × ভূমি × উচ্চতা পদ্ধতি';

  @override
  String get land_area => 'জমির ক্ষেত্রফল রূপান্তর';

  @override
  String get land_area_sub => 'শতক, কাঠা, বিঘা, একর, বর্গফুট, বর্গমিটার...';

  @override
  String get linear_units => 'দৈর্ঘ্য একক রূপান্তর';

  @override
  String get linear_units_sub => 'ফুট, ইঞ্চি, মিটার, গজ, হাত, সেমি, মিমি...';

  @override
  String get quadrilateral_side_sub =>
      'ক্ষেত্রফল থেকে দৈর্ঘ্য বা প্রস্থ নির্ণয়';

  @override
  String get circular_side_sub => 'ক্ষেত্রফল থেকে ব্যাসার্ধ বা ব্যাস নির্ণয়';

  @override
  String get triangular_side_sub => 'ক্ষেত্রফল থেকে ভূমি বা উচ্চতা নির্ণয়';

  @override
  String get appearance => 'চেহারা ও থিম';

  @override
  String get style => 'স্টাইল ও থিম';

  @override
  String get style_sub => 'থিম মোড • কালার প্যালেট • অ্যামোলেড';

  @override
  String get select_language => 'ভাষা নির্বাচন করুন';

  @override
  String get select_language_sub =>
      'অ্যাপের ভাষা পরিবর্তন করুন (ডিফল্ট / বাংলা)';

  @override
  String get language_system => 'ডিফল্ট';

  @override
  String get language_en => 'English (ইংরেজি)';

  @override
  String get language_bn => 'বাংলা (Bangla)';

  @override
  String get app_intro => 'অ্যাপ পরিচিতি';

  @override
  String get app_intro_sub => 'ওয়েলকাম গাইড ও ভাষা নির্বাচন দেখুন';

  @override
  String get about => 'অ্যাপ পরিচিতি ও তথ্য';

  @override
  String get developed_by => 'ডেভেলপার';

  @override
  String get developer_name => 'শফিকুল ইসলাম শামিম';

  @override
  String get news_and_updates => 'সংবাদ ও আপডেট';

  @override
  String get news_and_updates_sub => 'ফেসবুক ও গিটহাব চ্যানেল অনুসরণ করুন';

  @override
  String get check_for_updates => 'আপডেট চেক করুন';

  @override
  String get check_for_updates_sub =>
      'প্লে স্টোর / অ্যাপ স্টোরে আপডেট চেক করুন';

  @override
  String get version => 'ভার্সন';

  @override
  String get privacy_policy => 'গোপনীয়তা নীতি';

  @override
  String get privacy_policy_sub => 'গোপনীয়তা নীতি • শর্তাবলী';

  @override
  String get support => 'সাপোর্ট ও মতামত';

  @override
  String get rate_us => 'রেটিং দিন';

  @override
  String get rate_us_sub => 'আপনার একটি রেটিং আমাদের উৎসাহ যোগায়';

  @override
  String get try_more_apps => 'আমাদের অন্যান্য অ্যাপস';

  @override
  String get try_more_apps_sub =>
      'আমাদের তৈরি অন্যান্য প্রয়োজনীয় অ্যাপস দেখুন';

  @override
  String get feedback => 'মতামত পাঠান';

  @override
  String get feedback_sub => 'অ্যাপটি আরও উন্নত করতে আপনার মতামত দিন';

  @override
  String get style_settings => 'স্টাইল সেটিংস';

  @override
  String get accents_and_schemes => 'রং ও স্কিম';

  @override
  String get dynamic_color_default => 'ডায়নামিক কালার থিম (ডিফল্ট)';

  @override
  String get pink_color_default => 'ক্রিমসন-রেড কালার থিম (ডিফল্ট)';

  @override
  String get dynamic_theme_sub => 'ডিভাইসের সিস্টেম কালার অনুযায়ী পরিবর্তিত';

  @override
  String get fallback_theme_sub =>
      'ডিফল্ট ক্রিমসন-রেড থিম (ডায়নামিক কালার অনুপলব্ধ)';

  @override
  String get preferred_theme_mode => 'পছন্দের থিম মোড';

  @override
  String get theme_system => 'সিস্টেম';

  @override
  String get theme_light => 'লাইট';

  @override
  String get theme_dark => 'ডার্ক';

  @override
  String get display_options => 'ডিসপ্লে অপশন';

  @override
  String get amoled_black_mode => 'অ্যামোলেড ব্ল্যাক মোড';

  @override
  String get amoled_sub =>
      'ব্যাটারি সাশ্রয়ের জন্য সম্পূর্ণ কালো ব্যাকগ্রাউন্ড';

  @override
  String get welcome_headline => 'ল্যান্ড মেজারমেন্টে স্বাগতম';

  @override
  String get welcome_summary =>
      'সঠিক ও নির্ভরযোগ্য আধুনিক জমি পরিমাপের সহজ সমাধান';

  @override
  String get get_started => 'শুরু করুন';

  @override
  String get lang_default => 'ডিফল্ট';

  @override
  String get lang_bangla => 'বাংলা';

  @override
  String get lang_english => 'ইংরেজি';

  @override
  String get checking_for_updates => 'আপডেট চেক করা হচ্ছে...';

  @override
  String get connecting_to_store =>
      'প্লে স্টোর / অ্যাপ স্টোরের সাথে সংযোগ করা হচ্ছে...';

  @override
  String get new_update_available => 'নতুন আপডেট এসেছে!';

  @override
  String new_update_on_store(String store) {
    return '$store-এ নতুন আপডেট এসেছে!';
  }

  @override
  String version_available_on(String version, String store) {
    return 'ভার্সন v$version এখন $store-এ উপলব্ধ।';
  }

  @override
  String current_installed(String version, int build) {
    return 'বর্তমান ইনস্টল্ড: v$version (বিল্ড $build)';
  }

  @override
  String get whats_new => 'নতুন যা থাকছে:';

  @override
  String get update_now => 'আপডেট করুন';

  @override
  String update_on_store(String store) {
    return '$store থেকে আপডেট করুন';
  }

  @override
  String get later => 'পরে';

  @override
  String get update_check_failed => 'আপডেট চেক ব্যর্থ হয়েছে';

  @override
  String get app_up_to_date => 'আপনার অ্যাপটি আপ-টু-ডেট আছে!';

  @override
  String no_updates_found(String store) {
    return '$store-এ কোনো নতুন আপডেট পাওয়া যায়নি।';
  }

  @override
  String get awesome => 'ঠিক আছে';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get retry => 'পুনরায় চেষ্টা করুন';

  @override
  String get calculate => 'হিসাব করুন';

  @override
  String get clear => 'মুছুন';

  @override
  String get save => 'সংরক্ষণ করুন';

  @override
  String get delete => 'মুছে ফেলুন';

  @override
  String get copied => 'ক্লিপবোর্ডে কপি করা হয়েছে';

  @override
  String get share => 'শেয়ার করুন';

  @override
  String get result => 'ফলাফল';

  @override
  String get total_area => 'মোট ক্ষেত্রফল';

  @override
  String get length => 'দৈর্ঘ্য';

  @override
  String get width => 'প্রস্থ';

  @override
  String get height => 'উচ্চতা';

  @override
  String get base => 'ভূমি';

  @override
  String get radius => 'ব্যাসার্ধ';

  @override
  String get side => 'বাহু';

  @override
  String get reset => 'রিসেট';

  @override
  String get convert => 'রূপান্তর করুন';

  @override
  String get cancel => 'বাতিল';

  @override
  String get amount => 'পরিমাণ';

  @override
  String get feet => 'ফুট';

  @override
  String get inch_if_any => 'ইঞ্চি (যদি থাকে) (০-১১)';

  @override
  String get enter_value_length => 'মান লিখুন (দৈর্ঘ্য)';

  @override
  String get first_side => 'প্রথম বাহু';

  @override
  String get second_side => 'দ্বিতীয় বাহু';

  @override
  String get third_side => 'তৃতীয় বাহু';

  @override
  String get base_or_height => 'ভূমি বা উচ্চতা';

  @override
  String get amount_of_land_input => 'জমির পরিমাণ';

  @override
  String get first_length_foot => 'প্রথম দৈর্ঘ্য (ফুট)';

  @override
  String get second_length_foot => 'দ্বিতীয় দৈর্ঘ্য (ফুট)';

  @override
  String get first_width_foot => 'প্রথম প্রস্থ (ফুট)';

  @override
  String get second_width_foot => 'দ্বিতীয় প্রস্থ (ফুট)';

  @override
  String get please_enter_valid_radius => 'একটি সঠিক ব্যাসার্ধ দিন';

  @override
  String get please_enter_valid_length_width => 'সঠিক দৈর্ঘ্য ও প্রস্থ দিন';

  @override
  String get please_enter_valid_length => 'একটি সঠিক দৈর্ঘ্য দিন';

  @override
  String get please_enter_valid_lengths_widths =>
      'সঠিক দৈর্ঘ্য ও প্রস্থের মান দিন';

  @override
  String get please_enter_valid_sides => 'তিনটি বাহুর সঠিক মান দিন';

  @override
  String get please_enter_valid_base_height => 'সঠিক ভূমি ও উচ্চতার মান দিন';

  @override
  String get please_enter_valid_amount => 'একটি সঠিক পরিমাণ দিন';

  @override
  String get please_enter_valid_amount_of_land => 'সঠিক জমির পরিমাণ দিন';

  @override
  String get please_enter_valid_first_side => 'একটি সঠিক প্রথম বাহু দিন';

  @override
  String get please_enter_valid_base_or_height => 'সঠিক ভূমি বা উচ্চতা দিন';

  @override
  String get calculation_history => 'হিসাবের ইতিহাস';

  @override
  String get clear_all_history_title => 'সব ইতিহাস মুছবেন?';

  @override
  String get clear_all_history_confirm =>
      'আপনি কি নিশ্চিত? সংরক্ষিত সকল হিসাব মুছে যাবে।';

  @override
  String get copied_calculation => 'হিসাব ক্লিপবোর্ডে কপি হয়েছে';

  @override
  String get no_calculations_recorded => 'এখনো কোনো হিসাব রেকর্ড করা হয়নি।';

  @override
  String get filter_all => 'সকল';

  @override
  String get filter_amount_of_land => 'জমির পরিমাণ';

  @override
  String get filter_conversion => 'রূপান্তর';

  @override
  String get filter_side_calculation => 'বাহু নির্ণয়';

  @override
  String get could_not_open_link => 'লিংক খোলা সম্ভব হয়নি';

  @override
  String get no_email_client => 'কোনো ইমেইল অ্যাপ পাওয়া যায়নি';

  @override
  String get facebook_channel => 'ফেসবুক চ্যানেল';

  @override
  String get join_community_group => 'আমাদের কমিউনিটি গ্রুপে যোগ দিন';

  @override
  String get github_developer_profile => 'গিটহাব ডেভেলপার প্রোফাইল';

  @override
  String get check_open_source => 'ওপেন-সোর্স রিপোজিটরি দেখুন';

  @override
  String get formula_and_steps => 'সূত্র ও ধাপসমূহ';

  @override
  String get formula_and_calculation => 'সূত্র ও হিসাব';

  @override
  String get other_land_units_equivalent => 'অন্যান্য একক হিসাবে';

  @override
  String get converted_land_units => 'রূপান্তরিত জমির একক';

  @override
  String get in_other_units => 'অন্যান্য এককে';

  @override
  String get in_other_linear_units => 'অন্যান্য দৈর্ঘ্য এককে';

  @override
  String get land_area_conversion_title => 'জমির ক্ষেত্রফল রূপান্তর';

  @override
  String get converted_from => 'রূপান্তরিত থেকে';

  @override
  String converted_into_other_units(int count) {
    return 'অন্য $countটি এককে রূপান্তরিত';
  }

  @override
  String get converted_length => 'রূপান্তরিত দৈর্ঘ্য';

  @override
  String get linear_conversion_result => 'দৈর্ঘ্য রূপান্তরের ফলাফল';

  @override
  String get second_side_result => 'দ্বিতীয় বাহুর ফলাফল';

  @override
  String get triangular_calculated_dimension => 'ত্রিভুজের নির্ণীত মাপ';

  @override
  String get circular_dimensions => 'বৃত্তের মাপ';

  @override
  String get total_feet => 'মোট ফুট';

  @override
  String get share_as_text => 'টেক্সট হিসেবে শেয়ার';

  @override
  String get share_as_txt_file => '.txt ফাইল হিসেবে শেয়ার';

  @override
  String get color_emerald => 'এমারেল্ড';

  @override
  String get color_blossom => 'ব্লসম';

  @override
  String get color_ocean => 'ওশান';

  @override
  String get color_amber => 'অ্যাম্বার';

  @override
  String get color_coral => 'কোরাল';

  @override
  String get history_title_circular_plot => 'বৃত্তাকার জমি';

  @override
  String get history_title_height_based_triangle => 'ত্রিভুজ (উচ্চতাভিত্তিক)';

  @override
  String get history_title_rectangular_plot => 'আয়তাকার জমি';

  @override
  String get history_title_scalene_plot => 'বিষমবাহু (চার-বাহু) জমি';

  @override
  String get history_title_heron_triangle => 'ত্রিভুজ (হেরনের সূত্র)';

  @override
  String get history_title_square_plot => 'বর্গাকার জমি';

  @override
  String get history_title_circular_dimensions_calculation =>
      'বৃত্তের মাপ নির্ণয়';

  @override
  String get history_title_quadrilateral_side_calculation =>
      'চতুর্ভুজের বাহু নির্ণয়';

  @override
  String get history_title_triangular_side_calculation =>
      'ত্রিভুজের বাহু নির্ণয়';

  @override
  String get history_title_linear_units_conversion => 'দৈর্ঘ্য একক রূপান্তর';

  @override
  String get result_title_triangular_height_based =>
      'ত্রিভুজাকার জমির ক্ষেত্রফল (উচ্চতাভিত্তিক)';

  @override
  String get result_title_rectangular_land_area => 'আয়তাকার জমির ক্ষেত্রফল';

  @override
  String get result_title_scalene_land_area =>
      'বিষমবাহু জমির ক্ষেত্রফল (গড় পদ্ধতি)';

  @override
  String get result_title_triangular_side_based =>
      'ত্রিভুজাকার জমির ক্ষেত্রফল (তিন বাহুভিত্তিক)';

  @override
  String get result_title_square_land_area => 'বর্গাকার জমির ক্ষেত্রফল';

  @override
  String first_length_unit(String unit) {
    return 'প্রথম দৈর্ঘ্য ($unit)';
  }

  @override
  String second_length_unit(String unit) {
    return 'দ্বিতীয় দৈর্ঘ্য ($unit)';
  }

  @override
  String first_width_unit(String unit) {
    return 'প্রথম প্রস্থ ($unit)';
  }

  @override
  String second_width_unit(String unit) {
    return 'দ্বিতীয় প্রস্থ ($unit)';
  }

  @override
  String get history_abbr_l => 'দৈ';

  @override
  String get history_abbr_w => 'প্র';

  @override
  String get history_abbr_l1 => 'দৈ১';

  @override
  String get history_abbr_l2 => 'দৈ২';

  @override
  String get history_abbr_w1 => 'প্র১';

  @override
  String get history_abbr_w2 => 'প্র২';

  @override
  String get history_abbr_a => 'ক';

  @override
  String get history_abbr_b => 'খ';

  @override
  String get history_abbr_c => 'গ';

  @override
  String get history_label_given => 'প্রদত্ত';

  @override
  String get detail_area => 'ক্ষেত্রফল';

  @override
  String get detail_avg_length => 'গড় দৈর্ঘ্য';

  @override
  String get detail_avg_width => 'গড় প্রস্থ';

  @override
  String get detail_side_a => 'বাহু ক';

  @override
  String get detail_side_b => 'বাহু খ';

  @override
  String get detail_side_c => 'বাহু গ';

  @override
  String get detail_calculated_side => 'নির্ণীত বাহু';

  @override
  String get detail_given_side => 'প্রদত্ত বাহু';

  @override
  String get detail_from => 'থেকে';

  @override
  String get detail_sq_feet => 'বর্গফুট';

  @override
  String get detail_meters => 'মিটার';

  @override
  String get diameter => 'ব্যাস';

  @override
  String get circumference => 'পরিধি';

  @override
  String copied_value(String value) {
    return 'কপি করা হয়েছে: $value';
  }

  @override
  String total_area_with_unit(String unit) {
    return 'মোট ক্ষেত্রফল ($unit)';
  }

  @override
  String total_feet_value(String value) {
    return '(মোট ফুট = $value)';
  }

  @override
  String feet_total_value(String value) {
    return '$value মোট ফুট';
  }

  @override
  String get linear_units_conversion => 'দৈর্ঘ্য একক রূপান্তর';

  @override
  String total_feet_line(String value) {
    return 'মোট ফুট: $value ft';
  }

  @override
  String share_title_result(String title) {
    return '$title - ফলাফল';
  }

  @override
  String from_label(String value) {
    return 'থেকে: $value';
  }

  @override
  String base_area(String value) {
    return 'মূল ক্ষেত্রফল: $value sq ft';
  }

  @override
  String total_square_feet(String value) {
    return 'মোট বর্গফুট: $value sq ft';
  }

  @override
  String get equivalent_in_other_land_units => 'অন্যান্য জমির এককে সমতুল্য:';

  @override
  String get converted_to_other_land_units => 'অন্যান্য জমির এককে রূপান্তরিত:';

  @override
  String get calculated_with_app =>
      'ল্যান্ড মেজারমেন্ট অ্যাপ দিয়ে হিসাব করা হয়েছে';

  @override
  String share_subject(String title) {
    return '$title - জমি পরিমাপ';
  }

  @override
  String get result_copied_to_clipboard => 'ফলাফল ক্লিপবোর্ডে কপি করা হয়েছে!';

  @override
  String share_subject_file(String title) {
    return '$title - জমি পরিমাপের ফলাফল';
  }

  @override
  String get share_file_text => 'জমি পরিমাপ অ্যাপ থেকে নেওয়া হিসাবের ফলাফল';

  @override
  String get file_share_failed_copied =>
      'ফাইল শেয়ার করা যায়নি। ফলাফল ক্লিপবোর্ডে কপি করা হয়েছে!';

  @override
  String get share_result_options => 'ফলাফল শেয়ারের অপশন';

  @override
  String get share_as_text_sub =>
      'হিসাবের সারাংশ সরাসরি টেক্সট মেসেজ হিসেবে পাঠান';

  @override
  String get share_as_txt_file_option => '.txt ফাইল হিসেবে শেয়ার করুন';

  @override
  String get share_as_txt_file_sub =>
      'ফরম্যাট করা টেক্সট ডকুমেন্ট এক্সপোর্ট করুন (.txt ফাইল)';

  @override
  String formula_side_by_side(String a, String b, String result) {
    return 'বাহু × বাহু = $a ft × $b ft = $result sq ft';
  }

  @override
  String formula_length_by_width(String a, String b, String result) {
    return 'দৈর্ঘ্য × প্রস্থ = $a ft × $b ft = $result sq ft';
  }

  @override
  String get formula_average_method_title => 'গড় পদ্ধতি:';

  @override
  String formula_avg_length(String a, String b, String result) {
    return 'গড় দৈর্ঘ্য = ($a + $b) / 2 = $result ft';
  }

  @override
  String formula_avg_width(String a, String b, String result) {
    return 'গড় প্রস্থ = ($a + $b) / 2 = $result ft';
  }

  @override
  String formula_area_equals(String a, String b, String result) {
    return 'ক্ষেত্রফল = $a × $b = $result sq ft';
  }

  @override
  String formula_circular_area(String r, String result) {
    return 'π × ব্যাসার্ধ² = 3.1416 × ($r ft)² = $result sq ft';
  }

  @override
  String get formula_heron_title => 'হেরনের সূত্র:';

  @override
  String formula_semi_perimeter(String a, String b, String c, String s) {
    return 'অর্ধ-পরিধি (s) = ($a + $b + $c) / 2 = $s ft';
  }

  @override
  String formula_area_heron(String result) {
    return 'ক্ষেত্রফল = √(s(s-a)(s-b)(s-c)) = $result sq ft';
  }

  @override
  String formula_triangle_height(String b, String h, String result) {
    return '½ × ভূমি × উচ্চতা = 0.5 × $b ft × $h ft = $result sq ft';
  }

  @override
  String formula_other_side(String area, String side, String result) {
    return 'অন্য বাহু = ক্ষেত্রফল / প্রথম বাহু = $area sq ft / $side ft = $result ft';
  }

  @override
  String formula_circular_radius(String area, String result) {
    return 'ব্যাসার্ধ = √(ক্ষেত্রফল / π) = √($area / 3.1416) = $result ft';
  }

  @override
  String formula_missing_side(String area, String side, String result) {
    return 'অনুপস্থিত বাহু = (2 × ক্ষেত্রফল) / প্রদত্ত বাহু = (2 × $area) / $side = $result ft';
  }

  @override
  String get error_triangle_inequality =>
      'যেকোনো দুটি বাহুর সমষ্টি অবশ্যই তৃতীয় বাহুর চেয়ে বড় হতে হবে।';

  @override
  String get error_first_side_positive =>
      'প্রথম বাহুর মান শূন্যের চেয়ে বড় হতে হবে।';

  @override
  String get error_dimension_positive =>
      'প্রদত্ত মাত্রা শূন্যের চেয়ে বড় হতে হবে।';

  @override
  String get second_side_length_width => 'দ্বিতীয় বাহু (দৈর্ঘ্য/প্রস্থ)';

  @override
  String get calculated_height_base => 'নির্ণীত উচ্চতা / ভূমি';

  @override
  String new_version_available_on_store(String store) {
    return '$store-এ নতুন ভার্সন উপলব্ধ।';
  }

  @override
  String update_server_error(String code) {
    return 'সার্ভার স্ট্যাটাস কোড দিয়েছে: $code';
  }

  @override
  String update_no_connection(String store) {
    return '$store-এর সাথে সংযোগ করা যায়নি। অনুগ্রহ করে ইন্টারনেট সংযোগ পরীক্ষা করুন।';
  }

  @override
  String update_connection_timeout(String store) {
    return '$store-এর সাথে সংযোগের সময় শেষ হয়ে গেছে। অনুগ্রহ করে পরে আবার চেষ্টা করুন।';
  }

  @override
  String update_release_title_play(String version) {
    return 'Google Play-এ ভার্সন $version';
  }

  @override
  String update_newer_version_available(String version, String store) {
    return '$store-এ একটি নতুন ভার্সন ($version) উপলব্ধ।';
  }

  @override
  String get update_unexpected_error =>
      'আপডেট চেক করতে সমস্যা হয়েছে। অনুগ্রহ করে পরে আবার চেষ্টা করুন।';

  @override
  String get number_error => 'ত্রুটি';

  @override
  String get calculation_error => 'হিসাবটি সম্পন্ন করা যায়নি। অনুগ্রহ করে ইনপুট পরীক্ষা করুন।';

  @override
  String get default_language_display => 'ডিফল্ট (Default)';

  @override
  String get unit_inch => 'ইঞ্চি';

  @override
  String get unit_foot => 'ফুট';

  @override
  String get unit_yard => 'গজ';

  @override
  String get unit_cubit => 'হাত';

  @override
  String get unit_meter => 'মিটার';

  @override
  String get unit_centimeter => 'সেন্টিমিটার';

  @override
  String get unit_millimeter => 'মিলিমিটার';

  @override
  String get unit_shotok => 'শতক';

  @override
  String get unit_katha => 'কাঠা';

  @override
  String get unit_bigha => 'বিঘা';

  @override
  String get unit_square_feet => 'বর্গফুট';

  @override
  String get unit_square_meter => 'বর্গমিটার';

  @override
  String get unit_acre => 'একর';

  @override
  String get unit_hectare => 'হেক্টর';

  @override
  String get unit_kora => 'কড়া';

  @override
  String get unit_joistho => 'যষ্টি';

  @override
  String get unit_kani => 'কানি';

  @override
  String get inputs_label => 'ইনপুট:';

  @override
  String get follow_community =>
      'ঘোষণা ও রিলিজ লগ পেতে আমাদের কমিউনিটি চ্যানেলগুলো অনুসরণ করুন।';

  @override
  String unable_to_contact_store(String store) {
    return '$store-এর সাথে যোগাযোগ করা যায়নি। অনুগ্রহ করে ইন্টারনেট সংযোগ পরীক্ষা করুন।';
  }

  @override
  String get your_app_up_to_date => 'আপনার অ্যাপ সম্পূর্ণ আপ টু ডেট!';

  @override
  String installed_version(String version, String build, String store) {
    return 'ইনস্টলকৃত ভার্সন: v$version (বিল্ড $build)\n$store-এ কোনো নতুন আপডেট পাওয়া যায়নি।';
  }

  @override
  String get color_emerald_active => 'এমারেল্ড সক্রিয়';

  @override
  String get color_blossom_active => 'ব্লসম সক্রিয়';

  @override
  String get color_ocean_active => 'ওশান সক্রিয়';

  @override
  String get color_amber_active => 'অ্যাম্বার সক্রিয়';

  @override
  String get color_coral_active => 'কোরাল সক্রিয়';

  @override
  String get color_dynamic_active => 'ডাইনামিক সক্রিয়';

  @override
  String get color_pink_active => 'গোলাপী সক্রিয়';

  @override
  String get cat_custom_settings => 'কাস্টম সেটিংস';

  @override
  String get unit_customization => 'ইউনিট কাস্টমাইজেশন';

  @override
  String get unit_customization_sub => 'কড়া, যষ্টি ও কানি এককের মান পরিবর্তন করুন';

  @override
  String get unit_customization_info =>
      'যেকোনো ক্ষেত্রফলের একক ব্যবহার করে কড়া, যষ্টি ও কানির মান পরিবর্তন করুন। পরিবর্তনগুলো সাথে সাথে সকল হিসাবে কার্যকর হবে।';

  @override
  String value_of_one_unit(String unit) {
    return '১ $unit-এর মান';
  }

  @override
  String default_value_label(String value) {
    return 'ডিফল্ট: $value';
  }

  @override
  String get custom_badge => 'কাস্টম';

  @override
  String get apply_changes => 'পরিবর্তন প্রয়োগ করুন';

  @override
  String get reset_to_defaults => 'ডিফল্টে রিসেট করুন';

  @override
  String get custom_units_applied =>
      'এককের মান আপডেট ও সাথে সাথে কার্যকর করা হয়েছে';

  @override
  String get custom_units_reset => 'ডিফল্ট এককের মানে রিসেট করা হয়েছে';

  @override
  String please_enter_valid_unit_value(String unit) {
    return 'অনুগ্রহ করে $unit-এর জন্য একটি সঠিক ধনাত্মক মান লিখুন';
  }

  @override
  String get enter_value => 'মান লিখুন';
}
