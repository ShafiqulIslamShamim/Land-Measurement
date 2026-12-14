import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/units.dart';

/// User-supplied definition for one customizable regional land unit.
class CustomUnitInput {
  final double amount;
  final LandUnit referenceUnit;

  const CustomUnitInput({
    required this.amount,
    required this.referenceUnit,
  });
}

/// Manages customizable area definitions for regional units (Kora, Joistho, Kani).
///
/// Each unit's effective square-feet multiplier is stored independently so
/// editing one unit does not silently alter the others. Updates apply
/// immediately in memory and are persisted via [SharedPreferences].
class CustomUnitsService extends ChangeNotifier {
  static final CustomUnitsService _instance = CustomUnitsService._internal();
  factory CustomUnitsService() => _instance;
  CustomUnitsService._internal();

  static const List<LandUnit> customizableUnits = [
    LandUnit.kora,
    LandUnit.joistho,
    LandUnit.kani,
  ];

  static const String _sqFtPrefix = 'custom_unit_sq_ft_';
  static const String _displayUnitPrefix = 'custom_unit_display_unit_';
  static const double _epsilon = 1e-9;

  final Map<LandUnit, double> _sqFeetOverrides = {};
  final Map<LandUnit, LandUnit> _displayUnits = {};
  SharedPreferences? _preferences;

  Future<SharedPreferences> _prefs() async =>
      _preferences ??= await SharedPreferences.getInstance();

  bool isCustomizable(LandUnit unit) => customizableUnits.contains(unit);

  /// Active square-feet value for [unit], falling back to its built-in default.
  double sqFeetFor(LandUnit unit) =>
      _sqFeetOverrides[unit] ?? LandUnit.defaultSqFeet(unit);

  /// Preferred reference unit shown when editing [unit] (defaults to Shotok).
  LandUnit displayUnitFor(LandUnit unit) =>
      _displayUnits[unit] ?? LandUnit.shotok;

  /// Current active value of 1 [unit] expressed in its [displayUnitFor].
  double valueInDisplayUnit(LandUnit unit) {
    final refUnit = displayUnitFor(unit);
    final refSqFt = refUnit == unit
        ? LandUnit.defaultSqFeet(LandUnit.shotok)
        : sqFeetFor(refUnit);
    return sqFeetFor(unit) / refSqFt;
  }

  /// Whether [unit] currently differs from its built-in default value.
  bool isCustomized(LandUnit unit) {
    if (!isCustomizable(unit)) return false;
    return (sqFeetFor(unit) - LandUnit.defaultSqFeet(unit)).abs() > _epsilon;
  }

  bool get hasAnyCustomization => customizableUnits.any(isCustomized);

  /// Loads persisted custom unit definitions at app startup.
  Future<void> init() async {
    try {
      final prefs = await _prefs();
      // Clear first so a reload also drops overrides removed from storage.
      _sqFeetOverrides.clear();
      _displayUnits.clear();
      bool changed = true;

      for (final unit in customizableUnits) {
        final savedSqFt = prefs.getDouble('$_sqFtPrefix${unit.name}');
        if (savedSqFt != null && savedSqFt.isFinite && savedSqFt > 0) {
          _sqFeetOverrides[unit] = savedSqFt;
          changed = true;
        }

        final savedDisplayName = prefs.getString(
          '$_displayUnitPrefix${unit.name}',
        );
        if (savedDisplayName != null) {
          final parsed = LandUnit.values.where(
            (u) => u.name == savedDisplayName && u != unit,
          );
          if (parsed.isNotEmpty) {
            _displayUnits[unit] = parsed.first;
            changed = true;
          }
        }
      }

      if (changed) {
        notifyListeners();
      }
    } catch (_) {}
  }

  /// Validates, resolves, applies immediately, and persists [inputs].
  Future<void> applyCustomUnits(Map<LandUnit, CustomUnitInput> inputs) async {
    for (final entry in inputs.entries) {
      final unit = entry.key;
      final input = entry.value;
      if (!isCustomizable(unit)) {
        throw ArgumentError('Unit ${unit.name} is not customizable.');
      }
      if (!input.amount.isFinite || input.amount <= 0) {
        throw ArgumentError('Invalid amount for ${unit.name}.');
      }
      if (input.referenceUnit == unit) {
        throw ArgumentError('Unit ${unit.name} cannot reference itself.');
      }
    }

    final Map<LandUnit, double> resolved = {};

    // Pass 1: resolve entries defined in fixed (non-customizable) units first.
    for (final entry in inputs.entries) {
      if (!isCustomizable(entry.value.referenceUnit)) {
        resolved[entry.key] =
            entry.value.amount *
            LandUnit.defaultSqFeet(entry.value.referenceUnit);
      }
    }

    // Pass 2: resolve entries referencing another unit already resolved above.
    for (int i = 0; i < customizableUnits.length; i++) {
      for (final entry in inputs.entries) {
        if (resolved.containsKey(entry.key)) continue;
        final refSqFt = resolved[entry.value.referenceUnit];
        if (refSqFt != null) {
          resolved[entry.key] = entry.value.amount * refSqFt;
        }
      }
    }

    // Fallback: break any mutual reference cycle using prior active multipliers.
    for (final entry in inputs.entries) {
      resolved.putIfAbsent(
        entry.key,
        () => entry.value.amount * sqFeetFor(entry.value.referenceUnit),
      );
    }

    // Apply synchronously in memory so calculations reflect changes immediately.
    for (final entry in inputs.entries) {
      final unit = entry.key;
      final newSqFt = resolved[unit]!;
      if ((newSqFt - LandUnit.defaultSqFeet(unit)).abs() <= _epsilon) {
        _sqFeetOverrides.remove(unit);
      } else {
        _sqFeetOverrides[unit] = newSqFt;
      }
      _displayUnits[unit] = entry.value.referenceUnit;
    }

    notifyListeners();

    try {
      final prefs = await _prefs();
      for (final entry in inputs.entries) {
        final unit = entry.key;
        final override = _sqFeetOverrides[unit];
        if (override == null) {
          await prefs.remove('$_sqFtPrefix${unit.name}');
        } else {
          await prefs.setDouble('$_sqFtPrefix${unit.name}', override);
        }
        await prefs.setString(
          '$_displayUnitPrefix${unit.name}',
          entry.value.referenceUnit.name,
        );
      }
    } catch (_) {}
  }

  /// Resets a single customizable [unit] back to its built-in default.
  Future<void> resetUnit(LandUnit unit) async {
    if (!isCustomizable(unit)) return;

    _sqFeetOverrides.remove(unit);
    _displayUnits.remove(unit);
    notifyListeners();

    try {
      final prefs = await _prefs();
      await prefs.remove('$_sqFtPrefix${unit.name}');
      await prefs.remove('$_displayUnitPrefix${unit.name}');
    } catch (_) {}
  }

  /// Resets all customizable units back to their built-in defaults.
  Future<void> resetAll() async {
    _sqFeetOverrides.clear();
    _displayUnits.clear();
    notifyListeners();

    try {
      final prefs = await _prefs();
      for (final unit in customizableUnits) {
        await prefs.remove('$_sqFtPrefix${unit.name}');
        await prefs.remove('$_displayUnitPrefix${unit.name}');
      }
    } catch (_) {}
  }
}
