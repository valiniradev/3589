import 'package:shared_preferences/shared_preferences.dart'
    show SharedPreferences;

class AchievementsRepository {
  final SharedPreferences _preferences;
  AchievementsRepository({required SharedPreferences preferences})
    : _preferences = preferences;

  static const eggCrackerKey = 'eggCracker';
  static const beginnerLuckKey = 'beginnerLuck';
  static const dailyDiggerKey = 'dailyDigger';

  Future<void> setEggCracker() async {
    await _preferences.setBool(eggCrackerKey, true);
  }

  bool getEggCracker() {
    return _preferences.getBool(eggCrackerKey) ?? false;
  }

  Future<void> setBeginnerLuck() async {
    await _preferences.setBool(beginnerLuckKey, true);
  }

  bool getBeginnerLuck() {
    return _preferences.getBool(beginnerLuckKey) ?? false;
  }

  bool getDailyDigger() {
    return _preferences.getBool(dailyDiggerKey) ?? false;
  }

  Future<void> setSevenCountStartGame() async {
    await _preferences.setBool(dailyDiggerKey, true);
  }
}
