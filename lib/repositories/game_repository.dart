import 'package:shared_preferences/shared_preferences.dart';

class GameRepository {
  final SharedPreferences _preferences;
  static const String _bgCardSkinKey = 'bg-card-skin';
  static const String _levelKey = 'level';

  GameRepository({required SharedPreferences preferences})
    : _preferences = preferences;

  Future<void> updateBgSkin(String newBallSkin) async {
    await _preferences.setString(_bgCardSkinKey, newBallSkin);
  }

  getCardBgSkin() {
    return _preferences.getString(_bgCardSkinKey);
  }

  Future<void> updateLevel(int level) async {
    await _preferences.setInt(_levelKey, level);
  }

  int getLevel() {
    return _preferences.getInt(_levelKey) ?? 0;
  }
}
