import 'package:flutter/material.dart';

import 'screens/patient_registration_screen.dart';
import 'screens/patient_sign_in_screen.dart';
import 'screens/welcome_home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MediConnect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF08665B),
        ),
      ),
      home: Builder(
        builder: (context) {
          return WelcomeHomeScreen(
            onSignIn: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => const PatientSignInScreen(),
                ),
              );
            },
            onCreateAccount: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => const PatientRegistrationScreen(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}