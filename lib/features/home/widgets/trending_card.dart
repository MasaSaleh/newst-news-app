import 'package:flutter/material.dart';

import '../../../core/utils/time_formatter.dart';
import '../model/news_model.dart';
import 'news_image.dart';
import 'source_info.dart';
import '../../news_details/news_details_screen.dart';

class TrendingCard extends StatelessWidget {
  final NewsModel news;

  const TrendingCard({super.key, required this.news});

  static const Color _white = Color(0xFFFFFCFC);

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
      child: Container(
      width: 235,
      height: 139,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(7),
        child: Stack(
          fit: StackFit.expand,
          children: [
            NewsImage(url: news.urlToImage),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    news.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      height: 1.13,
                      color: _white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: SourceInfo(news: news, textColor: _white),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        TimeFormatter.long(context, news.publishedAt),
                        style: const TextStyle(fontSize: 14, color: _white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}
