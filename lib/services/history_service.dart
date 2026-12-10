import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/history_record.dart';

class HistoryService extends ChangeNotifier {
  static final HistoryService _instance = HistoryService._internal();
  factory HistoryService() => _instance;
  HistoryService._internal();

  final List<HistoryRecord> _records = [];
  SharedPreferences? _preferences;

  List<HistoryRecord> get records => List.unmodifiable(_records);

  /// Resolves the preferences store once and reuses it afterwards.
  Future<SharedPreferences> _prefs() async =>
      _preferences ??= await SharedPreferences.getInstance();

  Future<void> init() async {
    try {
      final prefs = await _prefs();
      final jsonList = prefs.getStringList('calc_history');
      if (jsonList != null) {
        _records.clear();
        for (final item in jsonList) {
          try {
            _records.add(HistoryRecord.fromJson(jsonDecode(item)));
          } catch (_) {}
        }
        notifyListeners();
      }
    } catch (_) {}
  }

  Future<void> addRecord(HistoryRecord record) async {
    _records.insert(0, record);
    // Keep max 100 recent calculations
    if (_records.length > 100) {
      _records.removeLast();
    }
    notifyListeners();

    try {
      final prefs = await _prefs();
      final list = _records.map((r) => jsonEncode(r.toJson())).toList();
      await prefs.setStringList('calc_history', list);
    } catch (_) {}
  }

  Future<void> clearHistory() async {
    _records.clear();
    notifyListeners();
    try {
      final prefs = await _prefs();
      await prefs.remove('calc_history');
    } catch (_) {}
  }

  Future<void> deleteRecord(String id) async {
    _records.removeWhere((r) => r.id == id);
    notifyListeners();
    try {
      final prefs = await _prefs();
      final list = _records.map((r) => jsonEncode(r.toJson())).toList();
      await prefs.setStringList('calc_history', list);
    } catch (_) {}
  }
}
