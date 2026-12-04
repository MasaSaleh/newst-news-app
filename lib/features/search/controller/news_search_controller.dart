import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/data_source/remote_source/dio_helper.dart';
import '../../home/data/news_repository.dart';
import '../../home/model/news_model.dart';

class NewsSearchController extends ChangeNotifier {
  final NewsRepository _repository = NewsRepository();
  final TextEditingController textController = TextEditingController();

  List<NewsModel> results = [];
  bool isLoading = false;
  String? error;
  String lastQuery = '';

  Timer? _debounce;
  int _requestId = 0;

  void onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () => search(value));
    notifyListeners();
  }

  Future<void> search(String value) async {
    _debounce?.cancel();
    final query = value.trim();
    if (query == lastQuery && error == null) return;
    lastQuery = query;

    if (query.length < 2) {
      results = [];
      error = null;
      isLoading = false;
      notifyListeners();
      return;
    }

    final requestId = ++_requestId;
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final result = await _repository.search(query);
      if (requestId != _requestId) return;
      results = result;
    } catch (e) {
      if (requestId != _requestId) return;
      error = DioHelper.errorMessage(e);
    }

    isLoading = false;
    notifyListeners();
  }

  void clear() {
    textController.clear();
    search('');
  }

  @override
  void dispose() {
    _debounce?.cancel();
    textController.dispose();
    super.dispose();
  }
}
