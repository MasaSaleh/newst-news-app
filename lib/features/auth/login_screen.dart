import 'package:flutter/material.dart';

import '../../core/data_source/local_source/prefs_manager.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/newspaper_background.dart';
import '../main_layout/main_layout.dart';
import 'auth_validators.dart';
import 'register_screen.dart';
import '../../core/localization/app_strings.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> onSignIn() async {
    if (!_formKey.currentState!.validate()) return;

    await PreferencesManager().setBool(PrefsKeys.isLoggedIn, true);
    await PreferencesManager()
        .setString(PrefsKeys.userEmail, _emailController.text.trim());

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainLayout()),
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
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: onSignIn,
                      child: Text(context.tr('Sign In')),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(context.tr("Don't have an account ?"), style: textTheme.bodyMedium),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RegisterScreen(),
                              ),
                            );
                          },
                          child: Text(context.tr('Sign Up')),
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
