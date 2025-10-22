class Article {
  final String title;
  final String source;
  final String url;
  final DateTime publishedAt;

  Article({
    required this.title,
    required this.source,
    required this.url,
    required this.publishedAt,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'source': source,
    'url': url,
    'publishedAt': publishedAt.toIso8601String(),
  };

  factory Article.fromJson(Map<String, dynamic> json) => Article(
    title: json['title'],
    source: json['source'],
    url: json['url'],
    publishedAt: DateTime.parse(json['publishedAt']),
  );
}
