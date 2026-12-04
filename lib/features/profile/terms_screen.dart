import 'package:flutter/material.dart';

import '../../core/localization/app_strings.dart';
import '../../core/theme/app_colors.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  static const String _termsEn =
      'By using Newst you agree that the news shown comes from NewsAPI and its '
      'publishers, and the app is not responsible for its content. Your data '
      '(name, email and bookmarks) is stored only on your device and is never '
      'sent anywhere. You can remove it at any time by logging out or uninstalling the app.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onBoardingBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          context.tr('Terms & Conditions'),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Text(
          context.isArabic ? context.tr('Terms text') : _termsEn,
          style: const TextStyle(
            fontSize: 16,
            height: 1.5,
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
