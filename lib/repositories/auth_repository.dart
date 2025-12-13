// lib/repositories/auth_repository.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_services.dart';

class AuthRepository {
  static const String _baseUrl = 'http://localhost:8080/api';

  // Сохраняет токен в SharedPreferences
  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
    ApiService.setToken(token);
  }

  // Получает токен из SharedPreferences
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  // Проверяет, авторизован ли пользователь
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    if(token != null){
      ApiService.setToken(token); // загружаем в память
    }
    return token != null;
  }

  // Выход из аккаунта
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    ApiService.clearToken();
    // Можно также очистить имя/email при необходимости
  }

  // Авторизация
  Future<String> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final String token = data['token'];
      await _saveToken(token);
      return token;
    } else {
      throw Exception('Ошибка входа: ${response.statusCode}');
    }
  }

  // Регистрация
  Future<void> register(String name, String email, String password) async {
    // 1. Регистрация
    final registerResponse = await http.post(
      Uri.parse('$_baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );

    if (registerResponse.statusCode != 201 && registerResponse.statusCode != 200) {
      final errorMsg = registerResponse.statusCode == 400 || registerResponse.statusCode == 422
          ? 'Некорректные данные'
          : 'Ошибка регистрации';
      throw Exception(errorMsg);
    }

    // 2. Автоматический вход после регистрации
    final loginResponse = await http.post(
      Uri.parse('$_baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    if (loginResponse.statusCode == 200) {
      final data = jsonDecode(loginResponse.body);
      final String token = data['token'];

      // Сохраняем токен
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', token);
      await prefs.setString('user_email', email);
      await prefs.setString('user_name', name);

      // Устанавливаем токен для последующих API-запросов
      ApiService.setToken(token);
    } else {
      throw Exception('Не удалось войти после регистрации');
    }
  }
}