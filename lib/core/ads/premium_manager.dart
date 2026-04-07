import 'package:shared_preferences/shared_preferences.dart';

class PremiumManager {
  static const String premiumKey = "premium_expiry";

  static Future<void> unlockPremium(int days) async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final expiry = now.add(Duration(days: days));

    await prefs.setString(premiumKey, expiry.toIso8601String());
  }

  static Future<bool> isPremium() async {
    final prefs = await SharedPreferences.getInstance();
    final expiryString = prefs.getString(premiumKey);

    if (expiryString == null) return false;

    final expiry = DateTime.parse(expiryString);
    return DateTime.now().isBefore(expiry);
  }
}