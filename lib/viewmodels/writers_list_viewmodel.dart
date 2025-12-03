import 'package:flutter/material.dart';
import '../models/writer2.dart';
import '../services/api_services.dart';

class WritersListViewModel extends ChangeNotifier {
  List<Writer> _writers = []; // Список поэтов
  bool _isLoading = false;     // Флаг загрузки
  String? _selectedCategory;  // текущая категория

  List<Writer> get writers => _writers;
  bool get isLoading => _isLoading;
  String? get selectedCategory => _selectedCategory;

  // Загрузка списка поэтов с сервера
  void fetchWriters({String? category}) async {
    _selectedCategory = category; // сохраняем выбранную категорию
    _isLoading = true;
    notifyListeners(); // Уведомляем UI о начале загрузки

    try {
      _writers = await ApiService.fetchWriters(category: category); // Загружаем данные
    } catch (e) {
      debugPrint("Error fetching writers: $e");
    }

    _isLoading = false;
    notifyListeners(); // Уведомляем UI о завершении загрузки
  }
}