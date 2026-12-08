import 'package:flutter/material.dart';

import 'patient_registration_screen.dart';

class PatientSignInScreen extends StatefulWidget {
  const PatientSignInScreen({super.key});

  @override
  State<PatientSignInScreen> createState() => _PatientSignInScreenState();
}

class _PatientSignInScreenState extends State<PatientSignInScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _hidePassword = true;

  String? _validateContact(String? value) {
    final contact = (value ?? '').trim();

    if (contact.isEmpty) {
      return 'Enter your email address or mobile number.';
    }

    if (contact.contains('@')) {
      final validEmail = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
      return validEmail.hasMatch(contact) ? null : 'Enter a valid email address.';
    }

    final mobile = contact.replaceAll(RegExp(r'[\s-]'), '');
    final validMobile = RegExp(r'^(?:0|\+94)7[0-9]{8}$');
    return validMobile.hasMatch(mobile)
        ? null
        : 'Enter a valid email or Sri Lankan mobile number.';
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Sign-in details are valid. Account verification comes next.'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFFF2F8F6);
    const teal = Color(0xFF08665B);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        title: const Text('MediConnect'),
        backgroundColor: background,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                children: [
                  const Icon(Icons.lock_outline, color: teal, size: 36),
                  const SizedBox(height: 16),
                  Text(
                    'Welcome back',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Sign in to manage your appointments.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Email or mobile number',
                      border: OutlineInputBorder(),
                      errorMaxLines: 2,
                    ),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: _validateContact,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    obscureText: _hidePassword,
                    autocorrect: false,
                    enableSuggestions: false,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      labelText: 'Password',
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        tooltip: _hidePassword ? 'Show password' : 'Hide password',
                        icon: Icon(
                          _hidePassword ? Icons.visibility : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() => _hidePassword = !_hidePassword);
                        },
                      ),
                    ),
                    validator: (value) => (value ?? '').isEmpty
                        ? 'Enter your password.'
                        : null,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _submit,
                    style: FilledButton.styleFrom(
                      backgroundColor: teal,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 54),
                    ),
                    child: const Text('Sign in'),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () {
                      FocusScope.of(context).unfocus();
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      Navigator.of(context).push<void>(
                        MaterialPageRoute<void>(
                          builder: (_) => const PatientRegistrationScreen(),
                        ),
                      );
                    },
                    child: const Text('Create an account'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}