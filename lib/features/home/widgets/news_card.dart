import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/time_formatter.dart';
import '../model/news_model.dart';
import 'news_image.dart';
import 'source_info.dart';
import '../../bookmark/widgets/bookmark_button.dart';
import '../../news_details/news_details_screen.dart';

class NewsCard extends StatelessWidget {
  final NewsModel news;

  const NewsCard({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => NewsDetailsScreen(news: news),
        ),
      ),
      behavior: HitTestBehavior.opaque,
      child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 68),
      child: Row(
        children: [
          NewsImage(url: news.urlToImage, width: 122, height: 68, radius: 4),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  news.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.2,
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
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    BookmarkButton(news: news, size: 20),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    );
  }
}
