import 'package:flutter/material.dart';

import 'screens/patient_home_screen.dart';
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
    const previewPatientHome = bool.fromEnvironment('PREVIEW_PATIENT_HOME');

    return MaterialApp(
      title: 'MediConnect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF08665B),
        ),
      ),
      home: previewPatientHome
          ? const PatientHomeScreen()
          : Builder(
        builder: (context) => WelcomeHomeScreen(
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
        ),
      ),
    );
  }
}