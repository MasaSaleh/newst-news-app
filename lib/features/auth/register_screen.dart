import 'package:flutter/material.dart';

import '../../core/data_source/local_source/prefs_manager.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/newspaper_background.dart';
import '../main_layout/main_layout.dart';
import 'auth_validators.dart';
import '../../core/localization/app_strings.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> onSignUp() async {
    if (!_formKey.currentState!.validate()) return;

    await PreferencesManager().setBool(PrefsKeys.isLoggedIn, true);
    await PreferencesManager()
        .setString(PrefsKeys.userEmail, _emailController.text.trim());

    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const MainLayout()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: NewspaperBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Image.asset('assets/images/logo.png', width: 263, height: 74),
                    const SizedBox(height: 24),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(context.tr('Welcome to Newts'), style: textTheme.titleLarge),
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: 'Email',
                      hint: 'usama@gmail.com',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: AuthValidators.email,
                    ),
                    const SizedBox(height: 12),
                    AppTextField(
                      label: 'Password',
                      hint: '*************',
                      controller: _passwordController,
                      isPassword: true,
                      validator: AuthValidators.password,
                    ),
                    const SizedBox(height: 12),
                    AppTextField(
                      label: 'Confirm Password',
                      hint: '*************',
                      controller: _confirmController,
                      isPassword: true,
                      validator: (value) => AuthValidators.confirmPassword(
                        value,
                        _passwordController.text,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: onSignUp,
                      child: Text(context.tr('Sign Up')),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(context.tr('Have an account ?'), style: textTheme.bodyMedium),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(context.tr('Sign In')),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
