import 'package:shared_preferences/shared_preferences.dart';

class ProfileRepository {
  final SharedPreferences _preferences;
  static const _userNameKey = 'userName';
  static const _userImageKey = 'profileImage';

  ProfileRepository({required SharedPreferences preferences})
    : _preferences = preferences;

  String? getUserName() {
    return _preferences.getString(_userNameKey);
  }

  Future<void> setUserName(String newNameValue) async {
    await _preferences.setString(_userNameKey, newNameValue);
  }

  String? getUserImage() {
    return _preferences.getString(_userImageKey);
  }

  Future<void> setUserImage(String newImageValue) async {
    await _preferences.setString(_userImageKey, newImageValue);
  }
}
