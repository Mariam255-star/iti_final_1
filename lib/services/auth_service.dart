import 'dart:async';
import 'package:flutter/foundation.dart';

/// Simple in-memory auth to run the app without Firebase.
/// Keeps users only for the lifetime of the app process.
class LocalUser {
  final String id;
  final String email;
  final String firstName;
  final String lastName;

  const LocalUser({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
  });
}

class AuthService {
  static final ValueNotifier<LocalUser?> currentUser =
      ValueNotifier<LocalUser?>(null);

  // Very naive in-memory user store: email -> {password, user}
  static final Map<String, Map<String, dynamic>> _usersByEmail = {};

  static Future<void> signIn(String email, String password) async {
    final record = _usersByEmail[email.toLowerCase()];
    if (record == null || record['password'] != password) {
      throw Exception('Invalid email or password');
    }
    currentUser.value = record['user'] as LocalUser;
  }

  static Future<void> signUp(
    String email,
    String password,
    String firstName,
    String lastName,
  ) async {
    final normalized = email.toLowerCase();
    if (_usersByEmail.containsKey(normalized)) {
      throw Exception('Account already exists');
    }
    final user = LocalUser(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      email: normalized,
      firstName: firstName,
      lastName: lastName,
    );
    _usersByEmail[normalized] = {'password': password, 'user': user};
    // Auto sign-in newly created user for convenience
    currentUser.value = user;
  }

  static Future<void> signOut() async {
    currentUser.value = null;
  }
}