import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import 'all_categories_screen.dart';
import 'all_trending_screen.dart';
import 'controller/home_controller.dart';
import 'widgets/categories_tabs.dart';
import 'widgets/news_card.dart';
import 'widgets/news_image.dart';
import 'widgets/trending_card.dart';
import '../../core/localization/app_strings.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onBoardingBackground,
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () => context.read<HomeController>().loadAll(),
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            final metrics = notification.metrics;
            if (metrics.axis == Axis.vertical &&
                metrics.pixels >= metrics.maxScrollExtent - 300) {
              context.read<HomeController>().loadMore();
            }
            return false;
          },
          child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            _TrendingHeader(),
            SizedBox(height: 24),
            _SectionTitle(
              title: 'Categories',
              light: false,
              onViewAll: _openAllCategories,
            ),
            SizedBox(height: 12),
            CategoriesTabs(),
            SizedBox(height: 16),
            _NewsList(),
            SizedBox(height: 24),
          ],
        ),
        ),
      ),
    );
  }
}

void _openAllTrending(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const AllTrendingScreen()),
  );
}

void _openAllCategories(BuildContext context) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const AllCategoriesScreen()),
  );
}

class _TrendingHeader extends StatelessWidget {
  const _TrendingHeader();

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Consumer<HomeController>(
      builder: (context, controller, child) {
        final bgImage =
            controller.trending.isNotEmpty ? controller.trending.first.urlToImage : null;

        return Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: topPadding + 48 + 44 + 70,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  NewsImage(url: bgImage),
                  Container(color: Colors.black.withValues(alpha: 0.7)),
                ],
              ),
            ),
            Column(
              children: [
                SizedBox(height: topPadding),
                SizedBox(
                  height: 48,
                  child: Center(
                    child: Image.asset('assets/images/logo.png', height: 28),
                  ),
                ),
                const SizedBox(height: 8),
                const _SectionTitle(
                  title: 'Trending News',
                  light: true,
                  onViewAll: _openAllTrending,
                ),
                const SizedBox(height: 12),
                SizedBox(height: 139, child: _trendingBody(controller)),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _trendingBody(HomeController controller) {
    if (controller.isTrendingLoading && controller.trending.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }
    if (controller.trendingError != null && controller.trending.isEmpty) {
      return _ErrorView(
        message: controller.trendingError!,
        onRetry: controller.fetchTrending,
        light: true,
      );
    }
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: controller.trending.length,
      separatorBuilder: (context, index) => const SizedBox(width: 12),
      itemBuilder: (context, index) =>
          TrendingCard(news: controller.trending[index]),
    );
  }
}

class _NewsList extends StatelessWidget {
  const _NewsList();

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder: (context, controller, child) {
        if (controller.isNewsLoading && controller.news.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(32),
            child: Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }
        if (controller.newsError != null && controller.news.isEmpty) {
          return _ErrorView(
            message: controller.newsError!,
            onRetry: controller.fetchNews,
          );
        }
        if (controller.news.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(32),
            child: Center(child: Text(context.tr('No news found'))),
          );
        }

        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: controller.news.length + (controller.isLoadingMore ? 1 : 0),
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            if (index == controller.news.length) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              );
            }
            return NewsCard(news: controller.news[index]);
          },
        );
      },
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final bool light;
  final void Function(BuildContext context) onViewAll;

  const _SectionTitle({
    required this.title,
    required this.light,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    final color = light ? const Color(0xFFFFFCFC) : AppColors.textPrimary;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              context.tr(title),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                height: 24 / 16,
                color: color,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => onViewAll(context),
            child: Text(
              context.tr('View all'),
              style: TextStyle(
                fontSize: 14,
                color: color,
                decoration: TextDecoration.underline,
                decorationColor: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  final bool light;

  const _ErrorView({
    required this.message,
    required this.onRetry,
    this.light = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = light ? Colors.white : AppColors.textSecondary;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              context.tr(message),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: color),
            ),
            TextButton(onPressed: onRetry, child: Text(context.tr('Try again'))),
          ],
        ),
      ),
    );
  }
}
