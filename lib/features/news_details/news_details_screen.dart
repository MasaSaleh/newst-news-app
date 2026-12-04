import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/time_formatter.dart';
import '../bookmark/widgets/bookmark_button.dart';
import '../home/model/news_model.dart';
import '../home/widgets/news_image.dart';
import '../home/widgets/source_info.dart';
import '../../core/localization/app_strings.dart';

class NewsDetailsScreen extends StatelessWidget {
  final NewsModel news;

  const NewsDetailsScreen({super.key, required this.news});

  String get _body {
    final parts = <String>[];
    if (news.description != null && news.description!.trim().isNotEmpty) {
      parts.add(news.description!.trim());
    }
    final content = news.content?.replaceAll(RegExp(r'\s*\[\+\d+ chars\]$'), '').trim();
    if (content != null && content.isNotEmpty && (parts.isEmpty || content != parts.first)) {
      parts.add(content);
    }
    return parts.join('\n\n');
  }

  Future<void> _openArticle(BuildContext context) async {
    final uri = Uri.tryParse(news.url);
    final opened = uri != null &&
        await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('Could not open the article'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onBoardingBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          style: IconButton.styleFrom(backgroundColor: const Color(0xFFFFFCFC)),
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          color: AppColors.textPrimary,
        ),
        title: Text(
          context.tr('News Details'),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
        children: [
          NewsImage(
            url: news.urlToImage,
            height: 228,
            width: double.infinity,
            radius: 4,
          ),
          const SizedBox(height: 12),
          Text(
            news.title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              height: 26 / 20,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Flexible(
                child: SourceInfo(
                  news: news,
                  textColor: AppColors.textPrimary,
                  withBorder: true,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                TimeFormatter.short(context, news.publishedAt),
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => Share.share('${news.title}\n\n${news.url}'),
                icon: const Icon(Icons.share_outlined),
                color: AppColors.textPrimary,
              ),
              BookmarkButton(news: news),
            ],
          ),
          if (news.author != null && news.author!.trim().isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              '${context.tr('By')} ${news.author}',
              style: const TextStyle(fontSize: 12, color: AppColors.mediumGray),
            ),
          ],
          const SizedBox(height: 12),
          Text(
            _body.isEmpty ? context.tr('No details available for this article.') : _body,
            style: const TextStyle(
              fontSize: 16,
              height: 24 / 16,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            onPressed: () => _openArticle(context),
            child: Text(context.tr('Read full article')),
          ),
        ],
      ),
    );
  }
}
