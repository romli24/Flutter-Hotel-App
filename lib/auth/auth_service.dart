class AuthService {
  static String? _userEmail;
  static String? _username;

  static bool isLoggedIn() => _userEmail != null;
  static String? currentUser() => _userEmail;
  static String? currentUsername() => _username;

  static Future<bool> login(String email, String pass) async {
    if (email.contains('@') && pass.length >= 4) {
      _userEmail = email;
      return true;
    }
    return false;
  }

  static Future<bool> register(String email, String pass, String username) async {
    _userEmail = email;
    _username = username;
    return true;
  }

  static void logout() {
    _userEmail = null;
    _username = null;
  }
}
