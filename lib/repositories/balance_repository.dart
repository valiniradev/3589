import 'package:shared_preferences/shared_preferences.dart';

class BalanceRepository {
  final SharedPreferences _preferences;
  static const String _balanceGameKey = 'coins_balance';

  BalanceRepository({required SharedPreferences preferences})
    : _preferences = preferences;

  double getBalance() {
    return _preferences.getDouble(_balanceGameKey) ?? 350.0;
  }

  Future<void> multiplyBalance(int muiltiplier) async {
    final result = muiltiplier * getBalance();
    await _preferences.setDouble(_balanceGameKey, result);
  }

  Future<void> updateBalance(double newBalanceGame, bool plus) async {
    var currentBalance = getBalance();
    if (plus) {
      currentBalance += newBalanceGame;
    } else {
      currentBalance -= newBalanceGame;
    }
    await _preferences.setDouble(_balanceGameKey, currentBalance);
  }

  Future<void> deleteBalance() async {
    await _preferences.remove(_balanceGameKey);
  }
}
