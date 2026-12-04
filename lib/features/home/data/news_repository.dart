import '../../../core/data_source/local_source/prefs_manager.dart';
import '../../../core/data_source/remote_source/api_constants.dart';
import '../../../core/data_source/remote_source/dio_helper.dart';
import '../model/news_category.dart';
import '../model/news_model.dart';
import '../model/news_page.dart';

class NewsRepository {
  String get _country =>
      PreferencesManager().getString(PrefsKeys.country) ?? 'us';

  Future<List<NewsModel>> getTrending() async {
    final response = await DioHelper().getData(
      path: ApiConstants.topHeadlines,
      query: {'country': _country, 'pageSize': 20},
    );
    return _parse(response.data, category: 'Trending');
  }

  static const int pageSize = 20;

  static const int _maxResults = 100;

  Future<NewsPage> getByCategory(NewsCategory category, {int page = 1}) async {
    final response = category.searchQuery != null
        ? await DioHelper().getData(
            path: ApiConstants.everything,
            query: {
              'q': category.searchQuery,
              'language': 'en',
              'sortBy': 'publishedAt',
              'pageSize': pageSize,
              'page': page,
            },
          )
        : await DioHelper().getData(
            path: ApiConstants.topHeadlines,
            query: {
              'country': _country,
              'category': category.category,
              'pageSize': pageSize,
              'page': page,
            },
          );

    final List articles = response.data['articles'] ?? [];
    final int total = response.data['totalResults'] ?? 0;
    final loadedSoFar = page * pageSize;

    return NewsPage(
      news: _parse(response.data, category: category.label),
      hasMore: articles.length == pageSize &&
          loadedSoFar < total &&
          loadedSoFar < _maxResults,
    );
  }

  Future<List<NewsModel>> search(String query) async {
    final response = await DioHelper().getData(
      path: ApiConstants.everything,
      query: {'q': query, 'language': 'en', 'sortBy': 'relevancy', 'pageSize': 30},
    );
    return _parse(response.data, category: 'Search');
  }

  List<NewsModel> _parse(dynamic data, {required String category}) {
    final List articles = data['articles'] ?? [];
    return articles
        .map((json) => NewsModel.fromJson(
              json as Map<String, dynamic>,
              category: category,
            ))
        .where((news) => news.isValid)
        .toList();
  }
}
