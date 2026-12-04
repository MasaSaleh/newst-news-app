import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class NewspaperBackground extends StatelessWidget {
  final Widget child;

  const NewspaperBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.authBackground,
        image: DecorationImage(
          image: AssetImage('assets/images/newspaper_bg.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: child,
    );
  }
}
