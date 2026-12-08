
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'login_page.dart';
import 'main_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

    return StreamBuilder(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final session = authService.currentSession;

        if (session != null) {
          return const MainPage();
        }

        return const LoginPage();
      },
    );
  }
}
