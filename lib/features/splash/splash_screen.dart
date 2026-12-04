import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/data_source/local_source/prefs_manager.dart';
import '../../core/widgets/newspaper_background.dart';
import '../auth/login_screen.dart';
import '../main_layout/main_layout.dart';
import '../onboarding/controller/onboarding_controller.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    navigateAfterSplash();
  }

  Future<void> navigateAfterSplash() async {
    await Future.delayed(const Duration(seconds: 2));

    final prefs = PreferencesManager();
    final bool isComplete = prefs.getBool(PrefsKeys.onBoardingComplete) ?? false;
    final bool isLoggedIn = prefs.getBool(PrefsKeys.isLoggedIn) ?? false;

    if (!mounted) return;

    final Widget next;
    if (!isComplete) {
      next = ChangeNotifierProvider(
        create: (context) => OnBoardingController(),
        child: const OnBoardingScreen(),
      );
    } else if (!isLoggedIn) {
      next = const LoginScreen();
    } else {
      next = const MainLayout();
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => next),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NewspaperBackground(
        child: Center(
          child: Image.asset('assets/images/logo.png', width: 263, height: 74),
        ),
      ),
    );
  }
}
