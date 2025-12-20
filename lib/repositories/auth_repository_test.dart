// lib/repositories/auth_repository.dart
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_services.dart';
import 'package:flutter/foundation.dart';

class AuthRepository {
  static const String _mockToken = 'mock_bearer_token_12345';

  static final AuthRepository _instance = AuthRepository._internal();
  factory AuthRepository() => _instance;
  AuthRepository._internal();

  // Проверка авторизации
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token') != null;
  }

  Future<String> login(String email, String password) async {
    try {
      // 1. Авторизация
      final authData = await ApiService.login(email, password);
      final String token = authData['token']!;
      final String userName = authData['userName']!;
      final String userEmail = authData['userEmail']!;
      /*
      final token = await ApiService.login(email, password);
      debugPrint('TOKEN $token');
       */
      ApiService.setToken(token); // ← устанавливаем токен в память для последующих запросов

      // 2. Загрузка прогресса
      final progressMap = await ApiService.fetchReadingProgress();
      debugPrint('ЗАГРУЗКА ПРОГРЕССА ШАГ 2 $progressMap');

      // 3. Сохранение токена и прогресса
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', token);
      await prefs.setString('user_email', userEmail);
      await prefs.setString('user_name', userName);

      debugPrint('TOKEN: $token');
      debugPrint('USER NAME: $userName');
      debugPrint('USER EMAIL: $userEmail');
      // Сохраняем прогресс в SharedPreferences
      for (final entry in progressMap.entries) {
        await prefs.setDouble('${entry.key}', entry.value);
      }
      return token;
    } catch (e) {
      throw Exception(e.toString());
    }

    // Простая заглушка: любой email + пароль длиной >= 6

    if (email.isNotEmpty && password.length >= 6) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', _mockToken);
      await prefs.setString('user_email', email);
      ApiService.setToken(_mockToken);
      return _mockToken;
    } else {
      throw Exception('Неверный email или пароль');
    }
  }

  Future<void> register(String name, String email, String password) async {
    try {
      final token = await ApiService.register(name, email, password);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', token);
      await prefs.setString('user_email', email);
      await prefs.setString('user_name', name);
      ApiService.setToken(token); // ← устанавливаем токен в память
      //final data = ApiService.login(email, password);
    } catch (e) {
      throw Exception(e.toString());
    }
    /*
    if (name.isNotEmpty && email.contains('@') && password.length >= 6) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_name', name);
      await prefs.setString('user_email', email);
      ApiService.setToken(_mockToken);
    } else {
      throw Exception('Проверьте корректность данных');
    } */
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    // 1. Получаем весь прогресс
    final keys = prefs.getKeys();
    final progressMap = <String, double>{};
    for (final key in keys) {
      if (key.startsWith('reading_progress_')) {
        final value = prefs.getDouble(key);
        if (value != null) {
          final idKey = key.replaceFirst('reading_progress_', '');
          progressMap[idKey] = value;
        }
      }
    }
    // 2. Отправляем на сервер (если есть прогресс)
    if (progressMap.isNotEmpty) {
      try {
        await ApiService.syncAllReadingProgress(progressMap);
      } catch (e) {
        // Игнорируем ошибку синхронизации при выходе
        debugPrint('Ошибка синхронизации прогресса: $e');
      }
    }
    debugPrint('DO $keys');
    // 3. Очищаем всё
    await prefs.clear(); // или удаляйте по ключам
    final keys2 = prefs.getKeys();
    debugPrint('AFTER $keys2');
    ApiService.clearToken();
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<String> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_name') ?? 'Гость';
  }
}