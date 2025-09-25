import 'package:flutter/material.dart';

// Keeping Firebase files in the project but not using them at runtime
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'firebase_options.dart';
import 'services/auth_service.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

// ================= MAIN APP =================

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Run without Firebase; files remain in project for future use.
  runApp(const BooksApp());
}

class BooksApp extends StatelessWidget {
  const BooksApp({super.key});
  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(seedColor: Colors.deepPurple);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Books App',
      theme: ThemeData(useMaterial3: true, colorScheme: scheme),
      home: const AuthGate(),
    );
  }
}

// ================= AUTH GATE =================

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});
  @override
  Widget build(BuildContext context) {
    // Listen to in-memory auth state
    return ValueListenableBuilder(
      valueListenable: AuthService.currentUser,
      builder: (context, user, _) {
        if (user == null) {
          return const LoginScreen();
        }
        return const HomeScreen();
      },
    );
  }
}
