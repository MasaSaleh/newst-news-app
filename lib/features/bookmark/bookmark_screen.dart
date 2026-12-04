import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/underline_tabs.dart';
import '../../core/utils/time_formatter.dart';
import '../home/model/news_model.dart';
import '../home/widgets/news_image.dart';
import '../home/widgets/source_info.dart';
import '../news_details/news_details_screen.dart';
import 'controller/bookmark_controller.dart';
import 'widgets/bookmark_button.dart';
import '../../core/localization/app_strings.dart';

class BookmarkScreen extends StatelessWidget {
  const BookmarkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onBoardingBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          context.tr('Bookmark'),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: Consumer<BookmarkController>(
        builder: (context, controller, child) {
          if (controller.bookmarks.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bookmark_border, size: 56, color: AppColors.mediumGray),
                    SizedBox(height: 12),
                    Text(
                      context.tr('No saved news yet.\nTap the bookmark icon on any news to save it.'),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.mediumGray),
                    ),
                  ],
                ),
              ),
            );
          }

          final items = controller.filteredBookmarks;
          return Column(
            children: [
              const SizedBox(height: 20),
              _FilterTabs(controller: controller),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  itemCount: items.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 16),
                  itemBuilder: (context, index) => _BookmarkCard(news: items[index]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _FilterTabs extends StatelessWidget {
  final BookmarkController controller;

  const _FilterTabs({required this.controller});

  @override
  Widget build(BuildContext context) {
    final filters = controller.filters;
    return UnderlineTabs(
      labels: [for (final f in filters) context.tr(f)],
      selectedIndex: filters.indexOf(controller.selectedFilter),
      onTap: (index) => controller.changeFilter(filters[index]),
    );
  }
}

class _BookmarkCard extends StatelessWidget {
  final NewsModel news;

  const _BookmarkCard({required this.news});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => NewsDetailsScreen(news: news)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NewsImage(
            url: news.urlToImage,
            height: 171,
            width: double.infinity,
            radius: 4,
          ),
          const SizedBox(height: 12),
          Text(
            news.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              height: 24 / 16,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Flexible(
                child: SourceInfo(
                  news: news,
                  textColor: AppColors.textPrimary,
                  withBorder: true,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                TimeFormatter.short(context, news.publishedAt),
                style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              const Spacer(),
              BookmarkButton(news: news),
            ],
          ),
        ],
      ),
    );
  }
}
