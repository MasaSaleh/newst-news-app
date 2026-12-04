import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../core/data_source/local_source/prefs_manager.dart';
import '../../core/theme/app_colors.dart';
import '../auth/login_screen.dart';
import 'controller/onboarding_controller.dart';
import 'model/onboarding_model.dart';
import '../../core/localization/app_strings.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  Future<void> onFinish(BuildContext context) async {
    await PreferencesManager().setBool(PrefsKeys.onBoardingComplete, true);

    if (!context.mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.read<OnBoardingController>();
    final onBoardingList = OnBoardingModel.onBoardingList;

    return Scaffold(
      backgroundColor: AppColors.onBoardingBackground,
      appBar: AppBar(
        backgroundColor: AppColors.onBoardingBackground,
        actions: [
          Consumer<OnBoardingController>(
            builder: (context, value, child) {
              if (value.isLastPage) {
                return const SizedBox.shrink();
              } else {
                return TextButton(
                  onPressed: () {
                    onFinish(context);
                  },
                  child: Text(context.tr('Skip')),
                );
              }
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: controller.pageController,
                  onPageChanged: (index) {
                    context.read<OnBoardingController>().onPageChanged(index);
                  },
                  itemCount: onBoardingList.length,
                  itemBuilder: (context, index) {
                    final model = onBoardingList[index];
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          Image.asset(model.image, fit: BoxFit.contain),
                          const SizedBox(height: 24),
                          Text(
                            context.tr(model.title),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              height: 26 / 20,
                              color: AppColors.darkGray,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            context.tr(model.description),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              height: 24 / 16,
                              color: AppColors.mediumGray,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              SmoothPageIndicator(
                controller: controller.pageController,
                count: onBoardingList.length,
                effect: const WormEffect(
                  activeDotColor: AppColors.primary,
                  dotColor: AppColors.dotInactive,
                  dotHeight: 12,
                  dotWidth: 12,
                  spacing: 8,
                ),
              ),
              const SizedBox(height: 64),
              Consumer<OnBoardingController>(
                builder: (context, value, child) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed: () {
                      if (!value.isLastPage) {
                        value.nextPage();
                      } else {
                        onFinish(context);
                      }
                    },
                    child: Text(context.tr(value.isLastPage ? 'Get Started' : 'Next')),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
