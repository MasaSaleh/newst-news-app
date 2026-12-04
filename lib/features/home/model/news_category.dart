enum NewsCategory {
  topNews('Top News', category: 'general'),
  politics('Politics', searchQuery: 'politics'),
  tech('Tech', category: 'technology'),
  business('Business', category: 'business'),
  sports('Sports', category: 'sports'),
  health('Health', category: 'health'),
  science('Science', category: 'science');

  final String label;
  final String? category;
  final String? searchQuery;

  const NewsCategory(this.label, {this.category, this.searchQuery});
}
