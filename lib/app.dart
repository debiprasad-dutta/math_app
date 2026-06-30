import 'package:flutter/material.dart';

import 'screens/auth_gate.dart';
import 'services/session_service.dart';
import 'theme/app_theme.dart';

class AdminMathApp extends StatelessWidget {
  const AdminMathApp({super.key, required this.sessionService});

  final SessionService sessionService;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin Math App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: AuthGate(sessionService: sessionService),
    );
  }
}
