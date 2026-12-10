import '../l10n/app_localizations.dart';
import '../services/custom_units_service.dart';

/// Linear units supported in Land Measurement
enum LinearUnit {
  inch('in'),
  foot('ft'),
  yard('yd'),
  cubit('cubit'), // হাত (Haat)
  meter('m'),
  centimeter('cm'),
  millimeter('mm');

  final String symbol;

  const LinearUnit(this.symbol);

  /// Localized display name using the supplied localizations.
  String localizedName(AppLocalizations l10n) => switch (this) {
        LinearUnit.inch => l10n.unit_inch,
        LinearUnit.foot => l10n.unit_foot,
        LinearUnit.yard => l10n.unit_yard,
        LinearUnit.cubit => l10n.unit_cubit,
        LinearUnit.meter => l10n.unit_meter,
        LinearUnit.centimeter => l10n.unit_centimeter,
        LinearUnit.millimeter => l10n.unit_millimeter,
      };

  /// Conversion multiplier to Feet
  double toFeetMultiplier() {
    switch (this) {
      case LinearUnit.inch:
        return 1.0 / 12.0;
      case LinearUnit.foot:
        return 1.0;
      case LinearUnit.yard:
        return 3.0;
      case LinearUnit.cubit:
        return 1.5; // 1 Haat / Cubit = 1.5 Feet
      case LinearUnit.meter:
        return 3.28084;
      case LinearUnit.centimeter:
        return 0.0328084;
      case LinearUnit.millimeter:
        return 0.00328084;
    }
  }

  /// Convert a value in this unit to Feet
  double toFeet(double value) => value * toFeetMultiplier();

  /// Convert from Feet to this unit
  double fromFeet(double feet) => feet / toFeetMultiplier();
}

/// Traditional & Metric Land Area units supported in Land Measurement
enum LandUnit {
  shotok('decimal'), // শতাংশ / শতক / Decimal
  katha('katha'), // কাঠা
  bigha('bigha'), // বিঘা
  squareFeet('sq ft'),
  squareMeter('sq m'),
  acre('acre'),
  hectare('ha'),
  kora('kora'), // কড়া
  joistho('joistho'), // যষ্টি
  kani('kani'); // কানি

  final String symbol;

  const LandUnit(this.symbol);

  /// Square feet in one Shotok (Decimal), the base of the traditional units.
  static const double shotokSqFt = 435.6;

  /// Square feet in one Katha (20 Katha = 1 Bigha).
  static const double kathaSqFt = 720.0;

  /// Square feet in one Kora (2 Shotok).
  static const double koraSqFt = shotokSqFt * 2;

  /// Square feet in one Joistho (10 Kora).
  static const double joisthoSqFt = koraSqFt * 10;

  /// Square feet in one Kani (80 Kora / 160 Shotok).
  static const double kaniSqFt = koraSqFt * 80;

  /// Built-in default conversion multiplier to Square Feet for [unit].
  static double defaultSqFeet(LandUnit unit) => switch (unit) {
        LandUnit.squareFeet => 1.0,
        LandUnit.squareMeter => 10.7639,
        LandUnit.shotok => shotokSqFt,
        LandUnit.katha => kathaSqFt,
        LandUnit.bigha => kathaSqFt * 20, // 20 Katha
        LandUnit.acre => 43560.0,
        LandUnit.hectare => 107639.0,
        LandUnit.kora => koraSqFt,
        LandUnit.joistho => joisthoSqFt,
        LandUnit.kani => kaniSqFt,
      };

  /// Localized display name using the supplied localizations.
  String localizedName(AppLocalizations l10n) => switch (this) {
        LandUnit.shotok => l10n.unit_shotok,
        LandUnit.katha => l10n.unit_katha,
        LandUnit.bigha => l10n.unit_bigha,
        LandUnit.squareFeet => l10n.unit_square_feet,
        LandUnit.squareMeter => l10n.unit_square_meter,
        LandUnit.acre => l10n.unit_acre,
        LandUnit.hectare => l10n.unit_hectare,
        LandUnit.kora => l10n.unit_kora,
        LandUnit.joistho => l10n.unit_joistho,
        LandUnit.kani => l10n.unit_kani,
      };

  /// Base conversion multiplier to Square Feet.
  ///
  /// This is the single source of truth for every land-area conversion; other
  /// code must reference these multipliers instead of repeating the numbers.
  double toSqFeetMultiplier() => switch (this) {
        LandUnit.kora ||
        LandUnit.joistho ||
        LandUnit.kani =>
          CustomUnitsService().sqFeetFor(this),
        _ => defaultSqFeet(this),
      };

  /// Convert an area given in this unit to Square Feet.
  double toSqFeet(double value) => value * toSqFeetMultiplier();

  /// Convert an area given in Square Feet to this unit.
  double fromSqFeet(double sqFeet) => sqFeet / toSqFeetMultiplier();
}
