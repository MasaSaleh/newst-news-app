import 'news_model.dart';

class NewsPage {
  final List<NewsModel> news;
  final bool hasMore;

  NewsPage({required this.news, required this.hasMore});
}
