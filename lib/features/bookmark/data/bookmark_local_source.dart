import 'package:hive_flutter/hive_flutter.dart';

import '../../home/model/news_model.dart';

class BookmarkLocalSource {
  static const String boxName = 'bookmarks';

  Box get _box => Hive.box(boxName);

  List<NewsModel> getAll() {
    final list = _box.values
        .map((value) => NewsModel.fromJson(value as Map))
        .toList();
    list.sort((a, b) => _savedAt(b.url).compareTo(_savedAt(a.url)));
    return list;
  }

  bool contains(String url) => _box.containsKey(url);

  Future<void> save(NewsModel news) async {
    await _box.put(news.url, {
      ...news.toJson(),
      'savedAt': DateTime.now().toIso8601String(),
    });
  }

  Future<void> remove(String url) async {
    await _box.delete(url);
  }

  DateTime _savedAt(String url) {
    final value = _box.get(url);
    return DateTime.tryParse(value?['savedAt'] ?? '') ?? DateTime(2000);
  }
}
