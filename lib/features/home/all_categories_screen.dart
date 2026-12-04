import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/localization/app_strings.dart';
import '../../core/theme/app_colors.dart';
import 'controller/home_controller.dart';
import 'model/news_category.dart';

class AllCategoriesScreen extends StatelessWidget {
  const AllCategoriesScreen({super.key});

  static const Map<NewsCategory, IconData> _icons = {
    NewsCategory.topNews: Icons.local_fire_department_outlined,
    NewsCategory.politics: Icons.account_balance_outlined,
    NewsCategory.tech: Icons.memory,
    NewsCategory.business: Icons.business_center_outlined,
    NewsCategory.sports: Icons.sports_soccer,
    NewsCategory.health: Icons.favorite_border,
    NewsCategory.science: Icons.science_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HomeController>();

    return Scaffold(
      backgroundColor: AppColors.onBoardingBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          context.tr('Categories'),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.4,
        ),
        itemCount: NewsCategory.values.length,
        itemBuilder: (context, index) {
          final category = NewsCategory.values[index];
          final isSelected = category == controller.selectedCategory;

          return InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () {
              controller.changeCategory(category);
              Navigator.pop(context);
            },
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected ? AppColors.primary : const Color(0xFFD3D3D3),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _icons[category],
                    size: 32,
                    color: isSelected ? Colors.white : AppColors.primary,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    context.tr(category.label),
                    style: TextStyle(
                      fontSize: 16,
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
