import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../news_details/news_details_screen.dart';
import 'controller/news_search_controller.dart';
import '../../core/localization/app_strings.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => NewsSearchController(),
      child: const _SearchView(),
    );
  }
}

class _SearchView extends StatelessWidget {
  const _SearchView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.onBoardingBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          context.tr('Search'),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          child: Column(
            children: [
              Consumer<NewsSearchController>(
                builder: (context, value, child) {
                  return TextField(
                    controller: value.textController,
                    onChanged: value.onChanged,
                    onSubmitted: value.search,
                    textInputAction: TextInputAction.search,
                    style: const TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: context.tr('Search'),
                      hintStyle: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFFA0A0A0),
                      ),
                      filled: false,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: const BorderSide(color: Color(0xFFD3D3D3)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: const BorderSide(color: AppColors.primary),
                      ),
                      suffixIcon: value.textController.text.isEmpty
                          ? const Icon(Icons.search, color: Color(0xFFA0A0A0))
                          : IconButton(
                              onPressed: value.clear,
                              icon: const Icon(Icons.close),
                            ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              const Expanded(child: _ResultsList()),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultsList extends StatelessWidget {
  const _ResultsList();

  @override
  Widget build(BuildContext context) {
    return Consumer<NewsSearchController>(
      builder: (context, value, child) {
        if (value.isLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }
        if (value.error != null) {
          return _Message(
            text: context.tr(value.error!),
            action: TextButton(
              onPressed: () => value.search(value.textController.text),
              child: Text(context.tr('Try again')),
            ),
          );
        }
        if (value.lastQuery.length < 2) {
          return _Message(text: context.tr('Type at least 2 letters to search'));
        }
        if (value.results.isEmpty) {
          return _Message(text: '${context.tr('No results for')} "${value.lastQuery}"');
        }

        return ListView.separated(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          itemCount: value.results.length,
          separatorBuilder: (context, index) =>
              const Divider(height: 24, color: Color(0xFFD3D3D3)),
          itemBuilder: (context, index) {
            final news = value.results[index];
            return InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NewsDetailsScreen(news: news),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, size: 20, color: Color(0xFF6D6D6D)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      news.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 24 / 16,
                        color: Color(0xFF6D6D6D),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _Message extends StatelessWidget {
  final String text;
  final Widget? action;

  const _Message({required this.text, this.action});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.mediumGray),
          ),
          if (action != null) action!,
        ],
      ),
    );
  }
}
