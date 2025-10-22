import 'dart:convert';
import 'package:http/http.dart' as http;
import '../aggregator/models/article.dart';

class ApiService {
  // Fetch news from a sample API (replace with real API)
  Future<List<Article>> fetchNews(String apiUrl) async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final articles = <Article>[];

      for (var item in data['articles']) {
        articles.add(
          Article(
            title: item['title'] ?? 'No title',
            source: item['source']['name'] ?? 'Unknown',
            url: item['url'] ?? '',
            publishedAt:
                DateTime.tryParse(item['publishedAt'] ?? '') ?? DateTime.now(),
          ),
        );
      }

      return articles;
    } else {
      throw Exception('Failed to fetch news');
    }
  }
}
