import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/localization/app_strings.dart';
import '../../core/theme/app_colors.dart';
import 'controller/home_controller.dart';
import 'widgets/news_card.dart';

class AllTrendingScreen extends StatelessWidget {
  const AllTrendingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onBoardingBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          context.tr('Trending News'),
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: Consumer<HomeController>(
        builder: (context, controller, child) {
          if (controller.trending.isEmpty) {
            return Center(child: Text(context.tr('No news found')));
          }
          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: controller.fetchTrending,
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: controller.trending.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  NewsCard(news: controller.trending[index]),
            ),
          );
        },
      ),
    );
  }
}
