import 'package:flutter/material.dart';

import '../../../core/data_source/local_source/prefs_manager.dart';
import '../../../core/data_source/remote_source/dio_helper.dart';
import '../data/news_repository.dart';
import '../model/news_category.dart';
import '../model/news_model.dart';

class HomeController extends ChangeNotifier {
  final NewsRepository _repository = NewsRepository();

  List<NewsModel> trending = [];
  bool isTrendingLoading = false;
  String? trendingError;

  NewsCategory selectedCategory = NewsCategory.topNews;
  List<NewsModel> news = [];
  bool isNewsLoading = false;
  String? newsError;

  int _page = 1;
  bool hasMore = false;
  bool isLoadingMore = false;

  int _newsRequestId = 0;

  HomeController() {
    loadAll();
  }

  Future<void> loadAll() async {
    await Future.wait([fetchTrending(), fetchNews()]);
  }

  Future<void> fetchTrending() async {
    isTrendingLoading = true;
    trendingError = null;
    notifyListeners();

    try {
      trending = await _repository.getTrending();
    } catch (error) {
      trendingError = DioHelper.errorMessage(error);
    }

    isTrendingLoading = false;
    notifyListeners();
  }

  Future<void> fetchNews() async {
    final requestId = ++_newsRequestId;
    isNewsLoading = true;
    isLoadingMore = false;
    newsError = null;
    _page = 1;
    notifyListeners();

    try {
      final result = await _repository.getByCategory(selectedCategory, page: 1);
      if (requestId != _newsRequestId) return;
      news = result.news;
      hasMore = result.hasMore;
    } catch (error) {
      if (requestId != _newsRequestId) return;
      newsError = DioHelper.errorMessage(error);
    }

    isNewsLoading = false;
    notifyListeners();
  }

  Future<void> loadMore() async {
    if (!hasMore || isLoadingMore || isNewsLoading) return;

    final requestId = _newsRequestId;
    isLoadingMore = true;
    notifyListeners();

    try {
      final result =
          await _repository.getByCategory(selectedCategory, page: _page + 1);
      if (requestId != _newsRequestId) return;
      _page++;
      final existing = news.map((n) => n.url).toSet();
      news = [...news, ...result.news.where((n) => !existing.contains(n.url))];
      hasMore = result.hasMore;
    } catch (error) {
      if (requestId != _newsRequestId) return;
      hasMore = false;
    }

    isLoadingMore = false;
    notifyListeners();
  }

  void changeCategory(NewsCategory category) {
    if (category == selectedCategory) return;
    selectedCategory = category;
    news = [];
    fetchNews();
  }

  String get countryCode =>
      PreferencesManager().getString(PrefsKeys.country) ?? 'us';

  Future<void> changeCountry(String code) async {
    if (code == countryCode) return;
    await PreferencesManager().setString(PrefsKeys.country, code);
    trending = [];
    news = [];
    await loadAll();
  }
}
