import 'dart:math' as math;
import '../l10n/app_localizations.dart';
import '../l10n/app_localizations_en.dart';
import '../models/units.dart';
import '../utils/formatters.dart';

class AreaCalculationResult {
  final double sqFeet;
  final Map<LandUnit, double> valuesByUnit;
  final String formulaDescription;

  AreaCalculationResult({
    required this.sqFeet,
    required this.valuesByUnit,
    required this.formulaDescription,
  });

  double getValue(LandUnit unit) => valuesByUnit[unit] ?? 0.0;
}

class SideCalculationResult {
  final double missingLengthFeet;
  final Map<LinearUnit, double> valuesByUnit;
  final int feetPart;
  final double inchPart;
  final String label;
  final String formulaDescription;
  final Map<String, String>? extraDimensions; // e.g. diameter, circumference

  SideCalculationResult({
    required this.missingLengthFeet,
    required this.valuesByUnit,
    required this.feetPart,
    required this.inchPart,
    required this.label,
    required this.formulaDescription,
    this.extraDimensions,
  });
}

class LinearConversionResult {
  final double totalFeet;
  final Map<LinearUnit, double> valuesByUnit;
  final int feetPart;
  final double inchPart;

  LinearConversionResult({
    required this.totalFeet,
    required this.valuesByUnit,
    required this.feetPart,
    required this.inchPart,
  });
}

class CalculationService {
  AppLocalizations _localizations(AppLocalizations? l10n) => l10n ?? AppLocalizationsEn();

  /// Parse compound length (e.g. 10 feet + 6 inches, or 5 meters + 2 inches) into total feet
  double parseLengthToFeet({
    required double primaryValue,
    required double inches,
    required LinearUnit unit,
  }) {
    final baseFeet = unit.toFeet(primaryValue);
    final inchFeet = unit == LinearUnit.foot ? (inches / 12.0) : 0.0;
    return baseFeet + inchFeet;
  }

  /// Format an area in square feet into all 10 Land Units
  AreaCalculationResult createAreaResult(double sqFeet, String formula) {
    final Map<LandUnit, double> map = {};
    for (final unit in LandUnit.values) {
      map[unit] = unit.fromSqFeet(sqFeet);
    }
    return AreaCalculationResult(
      sqFeet: sqFeet,
      valuesByUnit: map,
      formulaDescription: formula,
    );
  }

  /// Format linear feet into all linear units and feet-inch representation
  SideCalculationResult createSideResult({
    required double feet,
    required String label,
    required String formula,
    Map<String, String>? extra,
    AppLocalizations? l10n,
  }) {
    // double.floor() (used below) throws UnsupportedError for NaN/infinity.
    // Reject non-finite lengths here so callers get a catchable ArgumentError
    // instead of an app crash.
    if (!feet.isFinite) {
      throw ArgumentError(_localizations(l10n).calculation_error);
    }

    final Map<LinearUnit, double> map = {};
    for (final unit in LinearUnit.values) {
      map[unit] = unit.fromFeet(feet);
    }

    final feetInt = feet.floor();
    final remainingInches = (feet - feetInt) * 12.0;

    return SideCalculationResult(
      missingLengthFeet: feet,
      valuesByUnit: map,
      feetPart: feetInt,
      inchPart: remainingInches,
      label: label,
      formulaDescription: formula,
      extraDimensions: extra,
    );
  }

  // ==========================================
  // AMOUNT OF LAND CALCULATIONS
  // ==========================================

  /// Square: Area = Side * Side
  AreaCalculationResult calculateSquareArea(double sideFeet, {AppLocalizations? l10n}) {
    final localized = _localizations(l10n);
    final sqFeet = sideFeet * sideFeet;
    final formula = localized.formula_side_by_side(formatNumber(sideFeet), formatNumber(sideFeet), formatNumber(sqFeet));
    return createAreaResult(sqFeet, formula);
  }

  /// Rectangular: Area = Length * Width
  AreaCalculationResult calculateRectangularArea(double lengthFeet, double widthFeet, {AppLocalizations? l10n}) {
    final localized = _localizations(l10n);
    final sqFeet = lengthFeet * widthFeet;
    final formula = localized.formula_length_by_width(formatNumber(lengthFeet), formatNumber(widthFeet), formatNumber(sqFeet));
    return createAreaResult(sqFeet, formula);
  }

  /// Scalene Quadrilateral: Average Method (গড় পদ্ধতি)
  /// Length_avg = (L1 + L2) / 2
  /// Width_avg = (W1 + W2) / 2
  /// Area = Length_avg * Width_avg
  AreaCalculationResult calculateScaleneArea({
    required double length1Feet,
    required double length2Feet,
    required double width1Feet,
    required double width2Feet,
    AppLocalizations? l10n,
  }) {
    final localized = _localizations(l10n);
    final avgLength = (length1Feet + length2Feet) / 2.0;
    final avgWidth = (width1Feet + width2Feet) / 2.0;
    final sqFeet = avgLength * avgWidth;
    final formula = '${localized.formula_average_method_title}\n'
        '${localized.formula_avg_length(formatNumber(length1Feet), formatNumber(length2Feet), formatNumber(avgLength))}\n'
        '${localized.formula_avg_width(formatNumber(width1Feet), formatNumber(width2Feet), formatNumber(avgWidth))}\n'
        '${localized.formula_area_equals(formatNumber(avgLength), formatNumber(avgWidth), formatNumber(sqFeet))}';
    return createAreaResult(sqFeet, formula);
  }

  /// Circular: Area = π * r^2
  AreaCalculationResult calculateCircularArea(double radiusFeet, {AppLocalizations? l10n}) {
    final localized = _localizations(l10n);
    final sqFeet = math.pi * radiusFeet * radiusFeet;
    final formula = localized.formula_circular_area(formatNumber(radiusFeet), formatNumber(sqFeet));
    return createAreaResult(sqFeet, formula);
  }

  /// Triangular Side-Based: Heron's Formula
  /// s = (a + b + c) / 2
  /// Area = √(s * (s - a) * (s - b) * (s - c))
  AreaCalculationResult calculateTriangleHeron({
    required double sideAFeet,
    required double sideBFeet,
    required double sideCFeet,
    AppLocalizations? l10n,
  }) {
    final localized = _localizations(l10n);
    // NaN slips past every comparison below, so reject non-finite and
    // non-positive sides explicitly.
    if (!sideAFeet.isFinite ||
        !sideBFeet.isFinite ||
        !sideCFeet.isFinite ||
        sideAFeet <= 0 ||
        sideBFeet <= 0 ||
        sideCFeet <= 0) {
      throw ArgumentError(localized.error_triangle_inequality);
    }

    // Check triangle inequality
    if ((sideAFeet + sideBFeet <= sideCFeet) ||
        (sideAFeet + sideCFeet <= sideBFeet) ||
        (sideBFeet + sideCFeet <= sideAFeet)) {
      throw ArgumentError(localized.error_triangle_inequality);
    }

    final s = (sideAFeet + sideBFeet + sideCFeet) / 2.0;
    final sqFeet = math.sqrt(s * (s - sideAFeet) * (s - sideBFeet) * (s - sideCFeet));
    final formula = '${localized.formula_heron_title}\n'
        '${localized.formula_semi_perimeter(formatNumber(sideAFeet), formatNumber(sideBFeet), formatNumber(sideCFeet), formatNumber(s))}\n'
        '${localized.formula_area_heron(formatNumber(sqFeet))}';
    return createAreaResult(sqFeet, formula);
  }

  /// Triangular Height-Based: Area = 0.5 * Base * Height
  AreaCalculationResult calculateTriangleHeightBased({
    required double baseFeet,
    required double heightFeet,
    AppLocalizations? l10n,
  }) {
    final localized = _localizations(l10n);
    final sqFeet = 0.5 * baseFeet * heightFeet;
    final formula = localized.formula_triangle_height(formatNumber(baseFeet), formatNumber(heightFeet), formatNumber(sqFeet));
    return createAreaResult(sqFeet, formula);
  }

  // ==========================================
  // CONVERSIONS
  // ==========================================

  /// Convert amount from one Land Unit to all Land Units
  AreaCalculationResult convertLandArea({
    required double amount,
    required LandUnit fromUnit,
    AppLocalizations? l10n,
  }) {
    final localized = _localizations(l10n);
    final sqFeet = fromUnit.toSqFeet(amount);
    final formula = '${formatNumber(amount)} ${fromUnit.localizedName(localized)} = ${formatNumber(sqFeet)} sq ft';
    return createAreaResult(sqFeet, formula);
  }

  /// Convert linear measurement into all linear units
  LinearConversionResult convertLinear({
    required double primaryValue,
    required double inches,
    required LinearUnit fromUnit,
  }) {
    final totalFeet = parseLengthToFeet(
      primaryValue: primaryValue,
      inches: inches,
      unit: fromUnit,
    );

    final Map<LinearUnit, double> map = {};
    for (final unit in LinearUnit.values) {
      map[unit] = unit.fromFeet(totalFeet);
    }

    final feetInt = totalFeet.floor();
    final remainingInches = (totalFeet - feetInt) * 12.0;

    return LinearConversionResult(
      totalFeet: totalFeet,
      valuesByUnit: map,
      feetPart: feetInt,
      inchPart: remainingInches,
    );
  }

  // ==========================================
  // SIDE CALCULATIONS
  // ==========================================

  /// Quadrilateral Side: Given Area and First Side -> Calculate Second Side (Width)
  /// Width = Area / FirstSide
  SideCalculationResult calculateQuadrilateralSide({
    required double landAmount,
    required LandUnit landUnit,
    required double firstSideFeet,
    AppLocalizations? l10n,
  }) {
    final localized = _localizations(l10n);
    if (!firstSideFeet.isFinite || firstSideFeet <= 0) {
      throw ArgumentError(localized.error_first_side_positive);
    }
    if (!landAmount.isFinite || landAmount <= 0) {
      throw ArgumentError(localized.please_enter_valid_amount_of_land);
    }
    final totalSqFeet = landUnit.toSqFeet(landAmount);
    if (!totalSqFeet.isFinite) {
      throw ArgumentError(localized.please_enter_valid_amount_of_land);
    }
    final missingSideFeet = totalSqFeet / firstSideFeet;
    final formula = localized.formula_other_side(formatNumber(totalSqFeet), formatNumber(firstSideFeet), formatNumber(missingSideFeet));

    return createSideResult(
      feet: missingSideFeet,
      label: localized.second_side_length_width,
      formula: formula,
      l10n: localized,
    );
  }

  /// Circular Dimensions: Given Area -> Calculate Radius, Diameter, Circumference
  /// Radius = √(Area / π)
  /// Diameter = 2 * Radius
  /// Circumference = 2 * π * Radius
  SideCalculationResult calculateCircularDimensions({
    required double landAmount,
    required LandUnit landUnit,
    AppLocalizations? l10n,
  }) {
    final localized = _localizations(l10n);
    if (!landAmount.isFinite || landAmount <= 0) {
      throw ArgumentError(localized.please_enter_valid_amount_of_land);
    }
    final totalSqFeet = landUnit.toSqFeet(landAmount);
    if (!totalSqFeet.isFinite) {
      throw ArgumentError(localized.please_enter_valid_amount_of_land);
    }
    final radiusFeet = math.sqrt(totalSqFeet / math.pi);
    final diameterFeet = 2 * radiusFeet;
    final circumferenceFeet = 2 * math.pi * radiusFeet;

    final formula = localized.formula_circular_radius(formatNumber(totalSqFeet), formatNumber(radiusFeet));

    return createSideResult(
      feet: radiusFeet,
      label: localized.radius,
      formula: formula,
      extra: {
        'Diameter': '${formatNumber(diameterFeet)} ft (${formatNumber(LinearUnit.meter.fromFeet(diameterFeet))} m)',
        'Circumference': '${formatNumber(circumferenceFeet)} ft (${formatNumber(LinearUnit.meter.fromFeet(circumferenceFeet))} m)',
      },
      l10n: localized,
    );
  }

  /// Triangular Side: Given Area and (Base or Height) -> Calculate the other
  /// Missing = 2 * Area / GivenDimension
  SideCalculationResult calculateTriangularMissingSide({
    required double landAmount,
    required LandUnit landUnit,
    required double knownDimensionFeet,
    AppLocalizations? l10n,
  }) {
    final localized = _localizations(l10n);
    if (!knownDimensionFeet.isFinite || knownDimensionFeet <= 0) {
      throw ArgumentError(localized.error_dimension_positive);
    }
    if (!landAmount.isFinite || landAmount <= 0) {
      throw ArgumentError(localized.please_enter_valid_amount_of_land);
    }
    final totalSqFeet = landUnit.toSqFeet(landAmount);
    if (!totalSqFeet.isFinite) {
      throw ArgumentError(localized.please_enter_valid_amount_of_land);
    }
    final missingFeet = (2.0 * totalSqFeet) / knownDimensionFeet;
    final formula = localized.formula_missing_side(formatNumber(totalSqFeet), formatNumber(knownDimensionFeet), formatNumber(missingFeet));

    return createSideResult(
      feet: missingFeet,
      label: localized.calculated_height_base,
      formula: formula,
      l10n: localized,
    );
  }
}
