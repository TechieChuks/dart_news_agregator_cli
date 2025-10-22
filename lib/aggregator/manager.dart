import '../aggregator/models/article.dart';
import '../utils/api_service.dart';
import '../utils/storage.dart';

class NewsManager {
  final ApiService apiService;
  final Storage storage;

  NewsManager({required this.apiService, required this.storage});

  Future<List<Article>> getNews(String apiUrl, {bool useCache = true}) async {
    if (useCache) {
      final cached = await storage.loadArticles();
      if (cached.isNotEmpty) return cached;
    }

    final articles = await apiService.fetchNews(apiUrl);
    await storage.saveArticles(articles);
    return articles;
  }

  void displayNews(List<Article> articles) {
    for (var i = 0; i < articles.length; i++) {
      final a = articles[i];
      print('[$i] ${a.title} (${a.source}) - ${a.publishedAt.toLocal()}');
      print('     ${a.url}\n');
    }
  }
}
