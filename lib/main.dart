import 'package:edu_shelv/config/emulator_config.dart';
import 'package:edu_shelv/firebase_options.dart';
import 'package:edu_shelv/providers/authentication_provider.dart';
import 'package:edu_shelv/screens/auth/on_bording_screen.dart';
import 'package:edu_shelv/screens/auth/sign_in_screen.dart';
import 'package:edu_shelv/screens/nav.dart';
import 'package:edu_shelv/services/prefs.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Connect to emulators in every mode EXCEPT release
  if (!kReleaseMode) {
    await connectToEmulators();
  }

  await Prefs.initialize();
  runApp(ProviderScope(child: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Edu Shelv', home: App());
  }
}

class App extends ConsumerWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onBordingComplete = ref.watch(onBordingCompletedProvider);
    if (!onBordingComplete) {
      return OnBordingScreen();
    } else {
      final stateChanges = ref.watch(
        AuthenticationProvider.authStateProvider(),
      );
      final isAuthenticated = stateChanges.value != null;
      if (!isAuthenticated) {
        return SignInScreen();
      }
      return Nav();
    }
  }
}
