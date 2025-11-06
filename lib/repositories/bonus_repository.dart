import 'package:shared_preferences/shared_preferences.dart';

class BonusRepository {
  static const String _ballSkinKey = 'ball';
  static const String _lastTimestampKey = 'lastTimestamp';
  final SharedPreferences _preferences;

  BonusRepository({required SharedPreferences preferences})
    : _preferences = preferences;

  Future<void> saveLastTimestamp(DateTime timestamp) async {
    await _preferences.setString(
      _lastTimestampKey,
      timestamp.toIso8601String(),
    );
  }

  Future<DateTime?> loadLastTimestamp() async {
    final timestamp = _preferences.getString(_lastTimestampKey);
    return timestamp != null ? DateTime.tryParse(timestamp) : null;
  }

  Future<void> saveBonusBallSkin(String skin) async {
    await _preferences.setString(_ballSkinKey, skin);
  }
}
