import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';

/// Connects all Firebase services to local emulators.
///
/// Called automatically in debug & profile modes (i.e. everything except
/// release). Uses `10.0.2.2` on Android emulators and `localhost` elsewhere.
Future<void> connectToEmulators() async {
  final host = (!kIsWeb && defaultTargetPlatform == TargetPlatform.android)
      ? '10.0.2.2'
      : 'localhost';

  // Auth emulator
  await FirebaseAuth.instance.useAuthEmulator(host, 9099);

  // Firestore emulator
  FirebaseFirestore.instance.useFirestoreEmulator(host, 8080);

  // Realtime Database emulator
  FirebaseDatabase.instance.useDatabaseEmulator(host, 9000);

  debugPrint(
    '🔧 Connected to Firebase emulators (Auth:9099, Firestore:8080, Database:9000)',
  );
}
