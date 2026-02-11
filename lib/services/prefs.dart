import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

final onBordingCompletedProvider = StateProvider<bool>((ref) {
  return Prefs.isOnBordingCompleted();
});

class Prefs {
  static SharedPreferences? _prefs;
  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get prefs {
    if (_prefs == null) {
      throw Exception('Prefs not initialized');
    }
    return _prefs!;
  }

  static Future<void> setOnBordingCompleted(bool value, WidgetRef ref) async {
    await prefs.setBool('onboarding_completed', value);
    ref.read(onBordingCompletedProvider.notifier).state = value;
  }

  static bool isOnBordingCompleted() {
    return prefs.getBool('onboarding_completed') ?? false;
  }
}
