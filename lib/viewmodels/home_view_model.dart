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

  HomeViewModel() {
    _loadData();
  }

  Future<void> _loadData() async {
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
  }
}