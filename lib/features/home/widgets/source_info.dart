import 'package:flutter/material.dart';

import '../model/news_model.dart';

class SourceInfo extends StatelessWidget {
  final NewsModel news;
  final Color textColor;
  final bool withBorder;

  const SourceInfo({
    super.key,
    required this.news,
    required this.textColor,
    this.withBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 20,
          height: 20,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFCFC),
            shape: BoxShape.circle,
            border: withBorder
                ? Border.all(color: const Color(0xFFD3D3D3))
                : null,
          ),
          child: ClipOval(
            child: Image.network(
              news.sourceLogo,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Center(
                child: Text(
                  news.sourceName.isNotEmpty ? news.sourceName[0] : '?',
                  style: const TextStyle(fontSize: 9, color: Colors.black),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            news.sourceName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, height: 20 / 12, color: textColor),
          ),
        ),
      ],
    );
  }
}
