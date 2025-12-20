// lib/viewmodels/home_view_model.dart
import 'package:flutter/foundation.dart';
import '../services/api_services.dart';
import '../models/writer2.dart';
import '../models/article2.dart';
import 'package:flutter/foundation.dart';

class HomeViewModel with ChangeNotifier {
  List<Writer> _writers = [];
  List<Article> _articles = [];
  bool _isLoading = true;

  List<Writer> get writers => _writers;
  List<Article> get articles => _articles;
  bool get isLoading => _isLoading;

/*
  HomeViewModel() {
    _loadData();
  }

 */

  void toggleWriterFavorite(int id) {
    final writer = _writers.firstWhere((w) => w.id == id);
    writer.isFavorite = !writer.isFavorite;
    notifyListeners(); // HomeScreen обновится
  }

  void toggleArticleFavorite(int id) {
    final article = _articles.firstWhere((a) => a.id == id);
    article.isFavorite = !article.isFavorite;
    notifyListeners(); // HomeScreen обновится
  }

  /*
  Future<void> refreshData() async {
    _isLoading = true;
    notifyListeners();
    debugPrint('ОБНОВЛЕНИЕ ДАННЫХ НА ХОМЕ');
    try {
      // Получаем обновлённые данные с сервера, включая статус избранного
      final freshWriters = await ApiService.fetchWriters();

      // Обновляем локальное состояние
      _writers = freshWriters;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
  }*/

  Future<void> loadData() async {
    notifyListeners();
    try {
      // Получаем писателей и статьи из API
      final writers = await ApiService.fetchWriters(category: 'all');
      debugPrint('HOME WRITERS $writers');
      final articles = await ApiService.fetchArticles();

      _writers = writers;
      _articles = articles;
    } catch (e) {
      debugPrint('ERROR $e');
      _writers = [];
      _articles = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    notifyListeners();
  }
}