import 'package:shared_preferences/shared_preferences.dart';

/// Geliştirme aşamasındaki cihaz içi oturum deposu.
/// Canlı sürümde bu katman güvenli bir sunucu kimlik doğrulamasına taşınacak.
class LocalAccountStore {
  static const _nameKey = 'twm.user.name';
  static const _emailKey = 'twm.user.email';
  static const _goalKey = 'twm.user.goal';
  static const _signedInKey = 'twm.user.signed_in';

  Future<TwmAccount?> readAccount() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_signedInKey) != true) return null;
    final name = prefs.getString(_nameKey);
    final email = prefs.getString(_emailKey);
    if (name == null || email == null) return null;
    return TwmAccount(
      name: name,
      email: email,
      dailyGoal: prefs.getInt(_goalKey) ?? 20,
    );
  }

  Future<TwmAccount> register({
    required String name,
    required String email,
    required int dailyGoal,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, name);
    await prefs.setString(_emailKey, email);
    await prefs.setInt(_goalKey, dailyGoal);
    await prefs.setBool(_signedInKey, true);
    return TwmAccount(name: name, email: email, dailyGoal: dailyGoal);
  }

  Future<TwmAccount?> signIn(String email) async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString(_emailKey)?.toLowerCase() != email.toLowerCase()) {
      return null;
    }
    await prefs.setBool(_signedInKey, true);
    return readAccount();
  }

  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_signedInKey, false);
  }
}

class TwmAccount {
  const TwmAccount({
    required this.name,
    required this.email,
    required this.dailyGoal,
  });

  final String name;
  final String email;
  final int dailyGoal;
}
