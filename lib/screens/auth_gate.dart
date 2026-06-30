import 'package:flutter/material.dart';

import '../services/session_service.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key, required this.sessionService});

  final SessionService sessionService;

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late bool _isLoggedIn;

  @override
  void initState() {
    super.initState();
    _isLoggedIn = widget.sessionService.isLoggedIn;
  }

  void _showHome() {
    setState(() => _isLoggedIn = true);
  }

  void _showLogin() {
    setState(() => _isLoggedIn = false);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 280),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      child:
          _isLoggedIn
              ? HomeScreen(
                key: const ValueKey('home'),
                sessionService: widget.sessionService,
                onLoggedOut: _showLogin,
              )
              : LoginScreen(
                key: const ValueKey('login'),
                sessionService: widget.sessionService,
                onLoggedIn: _showHome,
              ),
    );
  }
}
