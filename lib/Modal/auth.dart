import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  Future<void> saveLogin(bool logged) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('islogged', logged);
  }

  Future<bool> getLogin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('islogged') ?? false; // Default to false if not found
  }
}
