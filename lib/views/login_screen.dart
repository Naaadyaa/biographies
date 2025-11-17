// lib/views/login_screen.dart
import 'package:flutter/material.dart';
import '../repositories/auth_repository.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authRepo = AuthRepository();
  bool _isLoading = false;

  void _login() async {
    setState(() => _isLoading = true);

    try {
      await _authRepo.login(_emailController.text, _passwordController.text);
      // Перейти на главный экран
      Navigator.pushReplacementNamed(context, '/');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Ошибка: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xFF1E1E1E),
        child: Stack(
          children: [
            // Фоновое изображение (как в макете)
            Positioned.fill(
              child: Image.asset(
                'assets/fon.png',
                fit: BoxFit.cover,
              ),
            ),
            // Полупрозрачный чёрный слой
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.6),
              ),
            ),
            // Контент
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 80), // отступ сверху
                  Padding(
                    padding: const EdgeInsets.only(left: 20), // ← Смещение текста правее
                    child: Text(
                      'Авторизация',
                      style: const TextStyle(
                        fontFamily: 'SofiaSansCondensed',
                        fontSize: 42,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFFEBC2F),
                      ),
                    ),
                  ),
                  const SizedBox(height: 60), // ← Увеличенный отступ до полей
                  Padding(
                    padding: const EdgeInsets.only(left: 0), // ← Поля тоже правее
                    child: TextField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        hintText: 'Почта', // ← Подсказка внутри
                        hintStyle: const TextStyle(
                          fontFamily: 'SofiaSansCondensed',
                          fontSize: 16,
                          color: Color(0xFFDAD5C6),
                        ),
                        filled: true,
                        fillColor: const Color.fromARGB(68, 165, 152, 123),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(color: Color(0xFFFEBC2F), width: 2),
                        ),
                      ),
                      style: const TextStyle(
                        fontFamily: 'SofiaSansCondensed',
                        fontSize: 16,
                        color: Color(0xFFDAD5C6),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.only(left: 0), // ← Поля правее
                    child: TextField(
                      controller: _passwordController,
                      decoration: InputDecoration(
                        hintText: 'Пароль', // ← Подсказка внутри
                        hintStyle: const TextStyle(
                          fontFamily: 'SofiaSansCondensed',
                          fontSize: 16,
                          color: Color(0xFFDAD5C6),
                        ),
                        filled: true,
                        fillColor: const Color.fromARGB(68, 165, 152, 123), 
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(color: Color(0xFFFEBC2F), width: 2),
                        ),
                      ),
                      obscureText: true,
                      style: const TextStyle(
                        fontFamily: 'SofiaSansCondensed',
                        fontSize: 16,
                        color: Color(0xFFDAD5C6),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.only(left: 0), // ← Кнопка правее
                    child: SizedBox(
                      width: 360, // ← Ширина как у полей (примерно)
                      height: 50, // ← Высота как у полей
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFEBC2F),
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: _isLoading
                              ? const CircularProgressIndicator()
                              : const Text(
                                  'Войти',
                                  style: TextStyle(
                                    fontFamily: 'SofiaSansCondensed',
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Padding(
                    padding: const EdgeInsets.only(left: 2), // ← "Нет аккаунта?" слева
                    child: Row(
                      children: [
                        Text(
                          'Нет аккаунта?',
                          style: const TextStyle(
                            fontFamily: 'SofiaSansCondensed',
                            fontSize: 16,
                            color: Color(0xFFDAD5C6),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/register');
                          },
                          child: const Text(
                            'Зарегистрироваться',
                            style: TextStyle(
                              fontFamily: 'SofiaSansCondensed',
                              fontSize: 16,
                              color: Color(0xFFFEBC2F),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}