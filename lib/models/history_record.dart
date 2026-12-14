import 'dart:math' as math;

class HistoryRecord {
  static final math.Random _idRandom = math.Random();

  /// A timestamp alone is not unique: two records created in the same
  /// millisecond previously shared an id and were deleted together.
  static String generateId() =>
      '${DateTime.now().microsecondsSinceEpoch}_'
      '${_idRandom.nextInt(1 << 31).toRadixString(36)}';

  final String id;
  final String title;
  final String category; // 'Amount of Land', 'Conversion', 'Side Calculation'
  final String inputsDescription;
  final String resultPrimary;
  final Map<String, String> details;
  final DateTime timestamp;

  final String? screenType;
  final Map<String, dynamic>? inputData;

  HistoryRecord({
    required this.id,
    required this.title,
    required this.category,
    required this.inputsDescription,
    required this.resultPrimary,
    required this.details,
    required this.timestamp,
    this.screenType,
    this.inputData,
  });

  String get effectiveScreenType {
    if (screenType != null && screenType!.isNotEmpty) return screenType!;
    final lowerTitle = title.toLowerCase();
    final lowerCat = category.toLowerCase();
    if (lowerTitle.contains('rectangular')) return 'rectangular';
    if (lowerTitle.contains('square')) return 'square';
    if (lowerTitle.contains('scalene')) return 'scalene';
    if (lowerTitle.contains('circular plot') || (lowerCat.contains('land') && lowerTitle.contains('circular'))) return 'circular_area';
    if (lowerTitle.contains('heron') || lowerTitle.contains('side-based') || (lowerCat.contains('land') && lowerTitle.contains('triangle') && !lowerTitle.contains('height'))) return 'side_based_triangle';
    if (lowerTitle.contains('height')) return 'height_based_triangle';
    if (lowerTitle.contains('land area conversion') || (lowerCat.contains('conversion') && lowerTitle.contains('land'))) return 'land_area_conversion';
    if (lowerTitle.contains('linear units conversion') || (lowerCat.contains('conversion') && lowerTitle.contains('linear'))) return 'linear_units_conversion';
    if (lowerTitle.contains('quadrilateral side') || (lowerCat.contains('side') && lowerTitle.contains('quadrilateral'))) return 'quadrilateral_side';
    if (lowerTitle.contains('circular dimension') || lowerTitle.contains('circular side') || (lowerCat.contains('side') && lowerTitle.contains('circular'))) return 'circular_side';
    if (lowerTitle.contains('triangular side') || (lowerCat.contains('side') && lowerTitle.contains('triangular'))) return 'triangular_side';
    return 'unknown';
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'category': category,
    'inputsDescription': inputsDescription,
    'resultPrimary': resultPrimary,
    'details': details,
    'timestamp': timestamp.toIso8601String(),
    if (screenType != null) 'screenType': screenType,
    if (inputData != null) 'inputData': inputData,
  };

  factory HistoryRecord.fromJson(Map<String, dynamic> json) => HistoryRecord(
    id: json['id'] as String,
    title: json['title'] as String,
    category: json['category'] as String,
    inputsDescription: json['inputsDescription'] as String,
    resultPrimary: json['resultPrimary'] as String,
    details: Map<String, String>.from(json['details'] as Map),
    timestamp: DateTime.parse(json['timestamp'] as String),
    screenType: json['screenType'] as String?,
    inputData: json['inputData'] != null ? Map<String, dynamic>.from(json['inputData'] as Map) : null,
  );
}
