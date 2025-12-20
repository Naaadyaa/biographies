// lib/views/register_screen.dart
import 'package:flutter/material.dart';
import '../repositories/auth_repository_test.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authRepo = AuthRepository();
  bool _isLoading = false;
  bool _obscurePassword = true; // ← по умолчанию скрыт

  void _register() async {
    setState(() => _isLoading = true);
    try {
      if (_emailController.text.contains('@') &&
          _passwordController.text.length >= 6 &&
          _nameController.text.isNotEmpty) {
        await _authRepo.register(
          _nameController.text,
          _emailController.text,
          _passwordController.text,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Аккаунт создан!')),
        );
        Navigator.pushReplacementNamed(context, '/login');
      } else {
        throw Exception('Проверьте данные');
      }
    } catch (e) {
      // Всплывающее окно с ошибкой — как на фото
      // Всплывающее окно с ошибкой
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.withOpacity(0.5), // прозрачность
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25), // закруглённые края
          ),
          content: Text(
            'Ошибка: $e',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        color: const Color(0xFF1E1E1E),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/fon.png', // ← используем то же изображение
                fit: BoxFit.cover,
              ),
            ),
            // Полупрозрачный чёрный слой
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.6),
              ),
            ),

            // Контент — начинается от верха, но не перекрывается фоном
            Padding(
              padding: const EdgeInsets.all(16),
              //child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 80),
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text(
                        'Регистрация',
                        style: const TextStyle(
                          fontFamily: 'SofiaSansCondensed',
                          fontSize: 42,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFFEBC2F),
                        ),
                      ),
                    ),

                    const SizedBox(height: 60),
                    TextField(
                      autofocus: true,
                      controller: _nameController,
                      decoration: InputDecoration(
                        hintText: 'Имя',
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
                    const SizedBox(height: 16),
                    TextField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        hintText: 'Почта',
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
                    const SizedBox(height: 16),
                    TextField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        hintText: 'Пароль',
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
                        // Иконка глаза
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                          icon: Icon(
                            _obscurePassword ? Icons.visibility_off : Icons.visibility,
                            color: const Color(0xFFDAD5C6),
                          ),
                        ),
                      ),
                      //obscureText: true,
                      style: const TextStyle(
                        fontFamily: 'SofiaSansCondensed',
                        fontSize: 16,
                        color: Color(0xFFDAD5C6),
                      ),
                    ),
                    const SizedBox(height: 24),

                    SizedBox(
                      width: 360,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _register,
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
                          'Зарегистрироваться',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'SofiaSansCondensed',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),

                    Row(
                      children: [
                        const Text(
                          'Уже есть аккаунт?',
                          style: TextStyle(
                            fontFamily: 'SofiaSansCondensed',
                            fontSize: 16,
                            color: Color(0xFFDAD5C6),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text(
                            'Войти',
                            style: TextStyle(
                              fontFamily: 'SofiaSansCondensed',
                              fontSize: 16,
                              color: Color(0xFFFEBC2F),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
             // ),
            ),
          ],
        ),
      ),
    );
  }
}