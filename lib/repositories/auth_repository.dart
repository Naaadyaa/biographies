// lib/repositories/auth_repository.dart
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  // Мок-токен
  static const String _mockToken = 'mock_bearer_token_123';

  // Проверяет, залогинен ли пользователь
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token') != null;
  }

  // Вход
  Future<String?> login(String email, String password) async {
    // Имитация задержки
    await Future.delayed(const Duration(milliseconds: 500));

    // Проверим email/password (для демонстрации)
    if (email == 'a@gav.com' && password == '1234') {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', _mockToken);
      await prefs.setString('user_email', email); // Сохраняем email
      return _mockToken;
    } else {
      throw Exception('Неверный email или пароль');
    }
  }

  // Регистрация (формальная)
  Future<void> register(String name, String email, String password) async {
    // Имитация задержки
    await Future.delayed(const Duration(milliseconds: 500));

    // Проверка (для демонстрации)
    if (email.contains('@') && password.length >= 6 && name.isNotEmpty) {
      // Сохраняем имя пользователя
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_name', name);
      await prefs.setString('user_email', email);
      // В реальной реализации тут был бы вызов API
    } else {
      throw Exception('Неверные данные');
    }
  }

  // Получить токен
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  // Выход
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('user_email');
    await prefs.remove('user_name');
  }

  // Получить имя пользователя (для SettingsScreen)
  Future<String> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('user_name') ?? 'Гость';
  }
}