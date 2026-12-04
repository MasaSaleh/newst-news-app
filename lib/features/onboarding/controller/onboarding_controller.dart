import 'package:flutter/material.dart';

import '../model/onboarding_model.dart';

class OnBoardingController extends ChangeNotifier {
  PageController pageController = PageController();
  int currentIndex = 0;
  bool isLastPage = false;

  void onPageChanged(int index) {
    currentIndex = index;

    if (index == OnBoardingModel.onBoardingList.length - 1) {
      isLastPage = true;
    } else {
      isLastPage = false;
    }

    notifyListeners();
  }

  void nextPage() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
