import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

class BonusRepository {
  static const String _predictionSkinKey = 'prediction';
  static const String _lastTimestampKey = 'lastTimestamp';
  static const String _countDaysKey = 'count-days';
  static const String _countTapsKey = 'count-taps';
  final SharedPreferences _preferences;

  BonusRepository({required SharedPreferences preferences})
    : _preferences = preferences;

  Future<void> setLastTimestamp(DateTime timestamp) async {
    await _preferences.setString(
      _lastTimestampKey,
      timestamp.toIso8601String(),
    );
  }

  Future<DateTime?> loadLastTimestamp() async {
    final timestamp = _preferences.getString(_lastTimestampKey);
    return timestamp != null ? DateTime.tryParse(timestamp) : null;
  }

  void saveBonusPrediction(String prediction) {
    _preferences.setString(_predictionSkinKey, prediction);
  }

  int getDaysCount() {
    return _preferences.getInt(_countDaysKey) ?? 0;
  }

  Future<void> savePlusOneDayCount(int value) async {
    log('savePlusOneDayCount $value');
    await _preferences.setInt(_countDaysKey, value);
  }
  int getTapsCount() {
    return _preferences.getInt(_countTapsKey) ?? 0;
  }

  Future<void> saveOneTapCount(int value) async {
    log('saveOneTapCount $value');
    await _preferences.setInt(_countTapsKey, value);
  }
}
