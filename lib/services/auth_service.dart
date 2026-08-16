import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

class AuthService {
  /// Admin login matching React dashboard Admin Panel
  Future<bool> login(String email, String password) async {
    if (email.isEmpty || password.isEmpty) return false;

    // Simulate authentication processing
    await Future.delayed(const Duration(milliseconds: 600));

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.prefsTokenKey, 'admin_token_${DateTime.now().millisecondsSinceEpoch}');
    await prefs.setString(AppConstants.prefsUserEmailKey, email);
    return true;
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.prefsTokenKey);
  }

  Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.prefsUserEmailKey);
  }

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.prefsTokenKey);
    await prefs.remove(AppConstants.prefsUserEmailKey);
  }
}