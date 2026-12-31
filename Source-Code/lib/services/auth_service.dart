import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AuthUser {
  const AuthUser({required this.name, required this.email});

  final String name;
  final String email;

  Map<String, dynamic> toJson() => {'name': name, 'email': email};

  factory AuthUser.fromJson(Map<String, dynamic> json) => AuthUser(
        name: json['name'] as String? ?? '',
        email: json['email'] as String? ?? '',
      );
}

class AuthResult {
  const AuthResult._({required this.ok, this.user, this.error});

  final bool ok;
  final AuthUser? user;
  final String? error;

  factory AuthResult.success(AuthUser user) => AuthResult._(ok: true, user: user);
  factory AuthResult.failure(String error) => AuthResult._(ok: false, error: error);
}

class AuthService {
  static const _usersKey = 'guardia_auth_users_v1';
  static const _sessionKey = 'guardia_auth_session_v1';

  static String? validateName(String? value) {
    final text = (value ?? '').trim();
    if (text.length < 2) return 'Please enter your full name';
    return null;
  }

  static String? validateEmail(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) return 'Email is required';
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(text)) return 'Enter a valid email address';
    return null;
  }

  static String? validatePassword(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return 'Password is required';
    if (text.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  Future<AuthUser?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_sessionKey);
    if (raw == null || raw.isEmpty) return null;
    try {
      return AuthUser.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<Map<String, Map<String, String>>> _loadUsers(SharedPreferences prefs) async {
    final raw = prefs.getString(_usersKey);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map(
        (key, value) => MapEntry(
          key,
          Map<String, String>.from(value as Map),
        ),
      );
    } catch (_) {
      return {};
    }
  }

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    final nameErr = validateName(name);
    if (nameErr != null) return AuthResult.failure(nameErr);
    final emailErr = validateEmail(email);
    if (emailErr != null) return AuthResult.failure(emailErr);
    final passErr = validatePassword(password);
    if (passErr != null) return AuthResult.failure(passErr);
    if (password != confirmPassword) {
      return AuthResult.failure('Passwords do not match');
    }

    final normalizedEmail = email.trim().toLowerCase();
    final prefs = await SharedPreferences.getInstance();
    final users = await _loadUsers(prefs);
    if (users.containsKey(normalizedEmail)) {
      return AuthResult.failure('An account with this email already exists.');
    }

    users[normalizedEmail] = {
      'name': name.trim(),
      'password': password,
    };
    await prefs.setString(_usersKey, jsonEncode(users));

    final user = AuthUser(name: name.trim(), email: normalizedEmail);
    await prefs.setString(_sessionKey, jsonEncode(user.toJson()));
    return AuthResult.success(user);
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final emailErr = validateEmail(email);
    if (emailErr != null) return AuthResult.failure(emailErr);
    final passErr = validatePassword(password);
    if (passErr != null) return AuthResult.failure(passErr);

    final normalizedEmail = email.trim().toLowerCase();
    final prefs = await SharedPreferences.getInstance();
    final users = await _loadUsers(prefs);
    final record = users[normalizedEmail];
    if (record == null) {
      return AuthResult.failure('No account found for this email. Please register first.');
    }
    if (record['password'] != password) {
      return AuthResult.failure('Incorrect password. Please try again.');
    }

    final user = AuthUser(
      name: record['name'] ?? normalizedEmail,
      email: normalizedEmail,
    );
    await prefs.setString(_sessionKey, jsonEncode(user.toJson()));
    return AuthResult.success(user);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }
}
