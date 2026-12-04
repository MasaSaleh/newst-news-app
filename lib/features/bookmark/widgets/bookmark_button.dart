import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../home/model/news_model.dart';
import '../controller/bookmark_controller.dart';
import '../../../core/localization/app_strings.dart';

class BookmarkButton extends StatelessWidget {
  final NewsModel news;
  final double size;

  const BookmarkButton({super.key, required this.news, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return Consumer<BookmarkController>(
      builder: (context, controller, child) {
        final saved = controller.isBookmarked(news.url);
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            controller.toggle(news);
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(context.tr(saved ? 'Removed from bookmarks' : 'Saved to bookmarks')),
                  duration: const Duration(seconds: 1),
                ),
              );
          },
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Icon(
              saved ? Icons.bookmark : Icons.bookmark_border,
              size: size,
              color: saved ? AppColors.primary : AppColors.textPrimary,
            ),
          ),
        );
      },
    );
  }
}
