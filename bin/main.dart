import 'dart:io';
import '../lib/aggregator/manager.dart';
import '../lib/utils/api_service.dart';
import '../lib/utils/storage.dart';

void main() async {
  final storage = Storage();
  final apiService = ApiService();
  final manager = NewsManager(apiService: apiService, storage: storage);

  bool running = true;
  print('=== News Aggregator CLI ===');

  while (running) {
    print('''
1. Fetch latest news
2. View cached news
3. Exit
''');

    stdout.write('Choice: ');
    final choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        stdout.write('Enter API URL: ');
        final url = stdin.readLineSync()!;
        try {
          final articles = await manager.getNews(url, useCache: false);
          manager.displayNews(articles);
        } catch (e) {
          print('Error fetching news: $e');
        }
        break;

      case '2':
        final cached = await manager.getNews('', useCache: true);
        if (cached.isEmpty) {
          print('No cached news available.');
        } else {
          manager.displayNews(cached);
        }
        break;

      case '3':
        running = false;
        print('Goodbye!');
        break;

      default:
        print('Invalid choice.');
    }
  }
}
