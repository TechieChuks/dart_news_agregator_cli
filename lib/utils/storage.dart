import 'dart:io';
import 'dart:convert';
import '../aggregator/models/article.dart';

class Storage {
  final String filePath;

  Storage({this.filePath = 'data/cache.json'});

  Future<void> saveArticles(List<Article> articles) async {
    final file = File(filePath);
    if (!await file.exists()) await file.create(recursive: true);
    final data = articles.map((a) => a.toJson()).toList();
    await file.writeAsString(jsonEncode(data));
  }

  Future<List<Article>> loadArticles() async {
    final file = File(filePath);
    if (!await file.exists()) return [];
    final content = await file.readAsString();
    if (content.isEmpty) return [];
    final List<dynamic> data = jsonDecode(content);
    return data.map((a) => Article.fromJson(a)).toList();
  }
}
