import 'package:shared_preferences/shared_preferences.dart'
    show SharedPreferences;

class AchievementsRepository {
  final SharedPreferences _preferences;
  AchievementsRepository({required SharedPreferences preferences})
    : _preferences = preferences;

  static const eggCrackerKey = 'eggCracker';
  static const beginnerLuckKey = 'beginnerLuck';
  static const dailyDiggerKey = 'dailyDigger';

  Future<void> setEggCracker(bool value) async {
    await _preferences.setBool(eggCrackerKey, value);
  }

  bool getEggCracker() {
    return _preferences.getBool(eggCrackerKey) ?? false;
  }

  Future<void> setBeginnerLuck(bool value) async {
    await _preferences.setBool(beginnerLuckKey, value);
  }

  bool getBeginnerLuck() {
    return _preferences.getBool(beginnerLuckKey) ?? false;
  }

  Future<void> setDailyDigger(bool value) async {
    await _preferences.setBool(dailyDiggerKey, value);
  }
  bool getDailyDigger() {
    return _preferences.getBool(dailyDiggerKey) ?? false;
  }

}
