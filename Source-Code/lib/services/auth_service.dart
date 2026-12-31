import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AuthResult {
  const AuthResult._({required this.success, this.error, this.userEmail, this.userName});

  factory AuthResult.ok({required String email, required String name}) =>
      AuthResult._(success: true, userEmail: email, userName: name);

  factory AuthResult.fail(String message) =>
      AuthResult._(success: false, error: message);

  final bool success;
  final String? error;
  final String? userEmail;
  final String? userName;
}

class AuthService {
  static const _usersKey = 'fire_wise_users';
  static const _sessionEmailKey = 'fire_wise_session_email';
  static const _sessionNameKey = 'fire_wise_session_name';

  static String _hashPassword(String email, String password) {
    final bytes = utf8.encode('firewise:${email.toLowerCase().trim()}:$password');
    var h1 = 0x811c9dc5;
    for (final b in bytes) {
      h1 ^= b;
      h1 = (h1 * 0x01000193) & 0xffffffff;
    }
    return h1.toRadixString(16).padLeft(8, '0');
  }

  Future<Map<String, Map<String, String>>> _loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map(
      (k, v) => MapEntry(k, Map<String, String>.from(v as Map)),
    );
  }

  Future<void> _saveUsers(Map<String, Map<String, String>> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usersKey, jsonEncode(users));
  }

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final trimmedName = name.trim();

    if (trimmedName.isEmpty) {
      return AuthResult.fail('Please enter your full name.');
    }
    if (!normalizedEmail.contains('@') || !normalizedEmail.contains('.')) {
      return AuthResult.fail('Please enter a valid email address.');
    }
    if (password.length < 6) {
      return AuthResult.fail('Password must be at least 6 characters.');
    }

    final users = await _loadUsers();
    if (users.containsKey(normalizedEmail)) {
      return AuthResult.fail('An account with this email already exists.');
    }

    users[normalizedEmail] = {
      'name': trimmedName,
      'passwordHash': _hashPassword(normalizedEmail, password),
    };
    await _saveUsers(users);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionEmailKey, normalizedEmail);
    await prefs.setString(_sessionNameKey, trimmedName);

    return AuthResult.ok(email: normalizedEmail, name: trimmedName);
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final users = await _loadUsers();
    final user = users[normalizedEmail];

    if (user == null) {
      return AuthResult.fail('No account found for this email.');
    }

    final expectedHash = user['passwordHash'];
    if (expectedHash != _hashPassword(normalizedEmail, password)) {
      return AuthResult.fail('Incorrect password. Please try again.');
    }

    final name = user['name'] ?? 'FireWise User';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionEmailKey, normalizedEmail);
    await prefs.setString(_sessionNameKey, name);

    return AuthResult.ok(email: normalizedEmail, name: name);
  }

  Future<({String? email, String? name})> currentUser() async {
    final prefs = await SharedPreferences.getInstance();
    return (
      email: prefs.getString(_sessionEmailKey),
      name: prefs.getString(_sessionNameKey),
    );
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionEmailKey);
    await prefs.remove(_sessionNameKey);
  }
}
