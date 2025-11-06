import 'package:shared_preferences/shared_preferences.dart'
    show SharedPreferences;

class AchievementsRepository {
  final SharedPreferences _preferences;
  AchievementsRepository({required SharedPreferences preferences})
    : _preferences = preferences;

  static const startCountKey = 'startCount';
  static const startTheGameThreeTimesKey = 'startTheGameThreeTimes';
  //
  static const pickUpBoombFiveTimesPerGameKey = 'pickUpBoombFiveTimes';
  static const pickUpGhostFiveTimesPerGameKey = 'pickUpGhostFiveTimes';
  static const pickUpCoinTenTimesPerGameKey = 'pickUpCoinTenTimes';
  static const pickUpRocketTenTimesPerGameKey = 'pickUpRocketTenTimes';
  //
  static const reachHundredPointsKey = 'reachHundredPoints';
  static const reachFiveHundredPointsKey = 'reachFiveHundredPoints';
  static const reachThousandPointsKey = 'reachThousandPoints';
  //
  static const unlockAllBallsKey = 'unlockAllBalls';

  int? getCountStartGame() {
    return _preferences.getInt(startCountKey);
  }

  Future<void> setCountStartGame(int value) async {
    await _preferences.setInt(startCountKey, value);
  }

  Future<void> setStatTheGameThreeTimes(bool value) async {
    await _preferences.setBool(startTheGameThreeTimesKey, value);
  }

  bool? getStatTheGameThreeTimes() {
    return _preferences.getBool(startTheGameThreeTimesKey);
  }

  Future<void> setPickUpRocketTenTimesPerGame() async {
    await _preferences.setBool(pickUpRocketTenTimesPerGameKey, true);
  }

  bool? getPickUpRocketTenTimesPerGame() {
    return _preferences.getBool(pickUpRocketTenTimesPerGameKey);
  }
}
