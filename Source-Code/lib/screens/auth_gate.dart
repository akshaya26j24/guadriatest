import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({
    super.key,
    required this.authenticatedBuilder,
  });

  final Widget Function(AuthUser user, VoidCallback onLogout) authenticatedBuilder;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  final _authService = AuthService();
  AuthUser? _user;
  bool _loading = true;
  bool _showRegister = false;

  @override
  void initState() {
    super.initState();
    _restoreSession();
  }

  Future<void> _restoreSession() async {
    final user = await _authService.getCurrentUser();
    if (!mounted) return;
    setState(() {
      _user = user;
      _loading = false;
    });
  }

  Future<void> _handleLogout() async {
    await _authService.logout();
    if (!mounted) return;
    setState(() {
      _user = null;
      _showRegister = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final currentUser = _user;
    if (currentUser != null) {
      return widget.authenticatedBuilder(currentUser, _handleLogout);
    }

    if (_showRegister) {
      return RegisterScreen(
        onBackToLogin: () => setState(() => _showRegister = false),
        onRegisterSuccess: _restoreSession,
      );
    }

    return LoginScreen(
      onLoginSuccess: _restoreSession,
    );
  }
}
