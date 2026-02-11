import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthenticationProvider {
  static StreamProvider<User?> authStateProvider() {
    return StreamProvider<User?>((ref) {
      return FirebaseAuth.instance.authStateChanges();
    });
  }
}
