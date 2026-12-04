import 'package:flutter/material.dart';

import '../../home/model/news_model.dart';
import '../data/bookmark_local_source.dart';

class BookmarkController extends ChangeNotifier {
  final BookmarkLocalSource _localSource = BookmarkLocalSource();

  static const String allFilter = 'All';

  List<NewsModel> bookmarks = [];
  String selectedFilter = allFilter;

  BookmarkController() {
    bookmarks = _localSource.getAll();
  }

  bool isBookmarked(String url) => _localSource.contains(url);

  Future<void> toggle(NewsModel news) async {
    if (isBookmarked(news.url)) {
      await _localSource.remove(news.url);
    } else {
      await _localSource.save(news);
    }
    bookmarks = _localSource.getAll();

    if (!filters.contains(selectedFilter)) selectedFilter = allFilter;
    notifyListeners();
  }

  List<String> get filters {
    final categories = <String>{};
    for (final news in bookmarks) {
      if (news.category != null) categories.add(news.category!);
    }
    return [allFilter, ...categories];
  }

  List<NewsModel> get filteredBookmarks {
    if (selectedFilter == allFilter) return bookmarks;
    return bookmarks.where((n) => n.category == selectedFilter).toList();
  }

  void changeFilter(String filter) {
    selectedFilter = filter;
    notifyListeners();
  }
}
