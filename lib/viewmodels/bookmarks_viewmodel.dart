// lib/viewmodels/bookmarks_viewmodel.dart
import 'package:flutter/foundation.dart';
import '../services/api_services.dart';
import '../models/writer2.dart';
import '../models/article2.dart';

class BookmarksViewModel with ChangeNotifier {
  List<Writer> _writers = [];
  List<Article> _articles = [];

  List<Writer> get writers => _writers;
  List<Article> get articles => _articles;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadBookmarkedContent() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Предполагается, что API возвращает только избранные записи
      // Если нет — вам нужно фильтровать по isFavorite == true
      final writersResponse = await ApiService.fetchWriters(category: 'all');
      final articlesResponse = await ApiService.fetchArticles();

      //_writers = writersResponse.toList();
      //_articles = articlesResponse.toList();

      _writers = writersResponse.where((w) => w.isFavorite).toList();
      _articles = articlesResponse.where((a) => a.isFavorite).toList();
    } catch (e) {
      // Можно добавить обработку ошибок
      _writers = [];
      _articles = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  // Метод для обновления статуса "избранное" у писателя
  Future<void> toggleWriterFavorite(int writerId) async {
    final index = _writers.indexWhere((w) => w.id == writerId);
    if (index == -1) return; // не найден — выходим
    // Удаляем из списка, потому что больше не избранный
    _writers.removeAt(index);
    /*
    final writer = _writers.firstWhere((w) => w.id == writerId, orElse: () => throw Exception('Writer not found'));
    writer.isFavorite = !writer.isFavorite;
     */
    notifyListeners();
  }

  // Аналогично для статьи
  Future<void> toggleArticleFavorite(int articleId) async {
    final index = _articles.indexWhere((a) => a.id == articleId);
    if (index == -1) return;
    _articles.removeAt(index);
    /*
    final article = _articles.firstWhere((a) => a.id == articleId, orElse: () => throw Exception('Article not found'));
    article.isFavorite = !article.isFavorite;
     */
    notifyListeners();
  }
}