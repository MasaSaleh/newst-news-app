class NewsModel {
  final String title;
  final String? description;
  final String? content;
  final String? author;
  final String sourceName;
  final String url;
  final String? urlToImage;
  final DateTime? publishedAt;

  final String? category;

  NewsModel({
    required this.title,
    required this.sourceName,
    required this.url,
    this.description,
    this.content,
    this.author,
    this.urlToImage,
    this.publishedAt,
    this.category,
  });

  factory NewsModel.fromJson(Map<dynamic, dynamic> json, {String? category}) {
    return NewsModel(
      title: json['title'] ?? '',
      description: json['description'],
      content: json['content'],
      author: json['author'],
      sourceName: json['source']?['name'] ?? 'Unknown',
      url: json['url'] ?? '',
      urlToImage: json['urlToImage'],
      publishedAt: DateTime.tryParse(json['publishedAt'] ?? ''),
      category: category ?? json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'content': content,
      'author': author,
      'source': {'name': sourceName},
      'url': url,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt?.toIso8601String(),
      'category': category,
    };
  }

  bool get isValid =>
      title.isNotEmpty &&
      title != '[Removed]' &&
      urlToImage != null &&
      urlToImage!.isNotEmpty;

  String get sourceLogo {
    final host = Uri.tryParse(url)?.host ?? '';
    return 'https://www.google.com/s2/favicons?domain=$host&sz=64';
  }
}
