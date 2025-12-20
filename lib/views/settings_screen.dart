// lib/views/settings_screen.dart
import 'package:flutter/material.dart';
import '../widgets/circular_progress_widget.dart';
import '../repositories/auth_repository_test.dart';
import '../services/api_services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import '../viewmodels/bookmarks_viewmodel.dart';
import '../views/bookmarks_screen.dart';


class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {

  String _userName = 'Загрузка...';
  bool _isDarkTheme = true;
  int _totalArticles = 0;
  int _readArticles = 0;
  int _totalBiographies = 0;
  int _readBiographies = 0;

  double get _readProgress => _totalArticles > 0 ? _readArticles / _totalArticles : 0.0;
  double get _biographyProgress => _totalBiographies > 0 ? _readBiographies / _totalBiographies : 0.0;

  @override
  void initState() {
    super.initState();
    _isDarkTheme = true;
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();

    // 1. Имя и email
    final name = prefs.getString('user_name') ?? 'Гость';
    final email = prefs.getString('user_email') ?? '';
    setState(() {
      _userName = email.isEmpty ? name : '$name\n$email';
    });

    // 2. Общее количество материалов
    try {
      // 3. Подсчёт прочитанных из SharedPreferences
      final keys = prefs.getKeys();
      int readArticles = 0;
      int readBiographies = 0;

      for (final key in keys) {
        if (key.startsWith('a_')) {
          final progress = prefs.getDouble(key) ?? 0.0;
          if (progress >= 0.95) readArticles++;
        } else if (key.startsWith('w_')) {
          final progress = prefs.getDouble(key) ?? 0.0;
          if (progress >= 0.95) readBiographies++;
        }
      }
      debugPrint('PROGRESS $readBiographies $readArticles');
      final articles = await ApiService.fetchArticles();
      final writers = await ApiService.fetchWriters(category: 'all');

      setState(() {
        _totalArticles = articles.length;
        _readArticles = readArticles;
        _totalBiographies = writers.length;
        _readBiographies = readBiographies;
      });
    } catch (e) {
      // При ошибке API — оставляем 0
      setState(() {
        _totalArticles = 0;
        //_readArticles = 0;
        _totalBiographies = 0;
        //_readBiographies = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Настройки'),
        titleTextStyle: const TextStyle(
          fontFamily: 'SofiaSansCondensed',
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Color(0xFFDAD5C6),
        ),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: const Color(0xFFDAD5C6),
        centerTitle: false,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView( // ← ДОБАВЛЕНО: скроллинг
        child: Container(
          color: const Color(0xFF1E1E1E),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Аватар + имя (в две строки)
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 70,
                      backgroundImage: AssetImage('assets/avatar.png'),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _userName,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'SofiaSansCondensed',
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFFEBC2F),
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Статистика — по левому краю (как другие заголовки)
              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  'Статистика',
                  style: TextStyle(
                    fontFamily: 'SofiaSansCondensed',
                    fontSize: 21,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFFDAD5C6),
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // Два прогресса рядом
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Прогресс по статьям
                  Column(
                    children: [
                      CircularProgressWidget(
                        progress: _readProgress,
                        label: '${_readArticles} из $_totalArticles',
                        radius: 55, // ← уменьшен для компактности
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'статей',
                        style: const TextStyle(
                          fontFamily: 'SofiaSansCondensed',
                          fontSize: 18,
                          color: Color(0xFFDAD5C6),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 32),
                  // Прогресс по биографиям
                  Column(
                    children: [
                      CircularProgressWidget(
                        progress: _biographyProgress,
                        label: '${_readBiographies} из $_totalBiographies',
                        radius: 55, // ← уменьшен для компактности
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'биографий',
                        style: const TextStyle(
                          fontFamily: 'SofiaSansCondensed',
                          fontSize: 18,
                          color: Color(0xFFDAD5C6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Персонализация — по левому краю
              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  'Персонализация',
                  style: TextStyle(
                    fontFamily: 'SofiaSansCondensed',
                    fontSize: 21,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFFDAD5C6),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              /*
              Container(
                width: MediaQuery.of(context).size.width * 0.9,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF333333),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Темная тема',
                      style: const TextStyle(
                        fontFamily: 'SofiaSansCondensed',
                        fontSize: 18,
                        color: Color(0xFFDAD5C6),
                      ),
                    ),
                    Container(
                      width: 40,
                      height: 20,
                      decoration: BoxDecoration(
                        color: _isDarkTheme
                            ? const Color(0xFFFEBC2F)
                            : const Color(0xFF333333),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.check,
                          size: 14,
                          color: _isDarkTheme
                              ? Colors.black
                              : Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),*/
              GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        backgroundColor: const Color(0xFF212121),
                        title: const Text(
                          'Подумай!',
                          style: TextStyle(
                            fontFamily: 'SofiaSansCondensed',
                            fontSize: 20,
                            color: Color(0xFFFEBC2F),
                          ),
                        ),
                        content: Text(
                          'Тёмная тема снижает нагрузку на глаза при слабом освещении и экономит заряд батареи на OLED-экранах!\n\n\nP.S. УПС.. до светлой разработчики еще не добрались',
                          style: const TextStyle(
                            fontFamily: 'SofiaSansCondensed',
                            fontSize: 16,
                            color: Color(0xFFDAD5C6),
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text(
                              'Понял',
                              style: TextStyle(
                                fontFamily: 'SofiaSansCondensed',
                                color: Color(0xFFFEBC2F),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.9,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF333333),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Темная тема',
                        style: const TextStyle(
                          fontFamily: 'SofiaSansCondensed',
                          fontSize: 18,
                          color: Color(0xFFDAD5C6),
                        ),
                      ),
                      Container(
                        width: 40,
                        height: 20,
                        decoration: BoxDecoration(
                          color: _isDarkTheme
                              ? const Color(0xFFFEBC2F)
                              : const Color(0xFF333333),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.check,
                            size: 14,
                            color: _isDarkTheme ? Colors.black : Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Профиль — по левому краю
              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  'Профиль',
                  style: TextStyle(
                    fontFamily: 'SofiaSansCondensed',
                    fontSize: 21,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFFDAD5C6),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Выход'),
                      content: const Text('Вы уверены, что хотите выйти?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          style: TextButton.styleFrom(
                            foregroundColor: const Color.fromARGB(255, 233, 165, 20),
                          ),
                          child: const Text('Отмена'),
                        ),
                        TextButton(
                          onPressed: () async { // ← async
                            Navigator.pop(context);
                            // Выполняем выход
                            await AuthRepository().logout(); // ← очищаем токен
                            // Переходим на экран входа
                            Navigator.pushReplacementNamed(context, '/login'); // ← переход
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: const Color.fromARGB(255, 233, 165, 20),
                          ),
                          child: const Text('Выйти'),
                        ),
                      ],
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF333333),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'Выйти?',
                    style: const TextStyle(
                      fontFamily: 'SofiaSansCondensed',
                      fontSize: 18,
                      color: Color(0xFFDAD5C6),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Удаление аккаунта'),
                      content: const Text('Это действие нельзя отменить. Вы уверены?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          style: TextButton.styleFrom(
                            foregroundColor: const Color.fromARGB(255, 233, 165, 20),
                          ),
                          child: const Text('Отмена'),
                        ),
                        TextButton(
                          onPressed: () async { // ← async
                            Navigator.pop(context);
                            // Выполняем выход
                            await AuthRepository().logout(); // ← очищаем токен
                            // Переходим на экран входа
                            Navigator.pushReplacementNamed(context, '/login'); // ← переход
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: const Color.fromARGB(255, 233, 165, 20),
                          ),
                          child: const Text('Удалить'),
                        ),
                      ],
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF333333),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'Удалить аккаунт?',
                    style: const TextStyle(
                      fontFamily: 'SofiaSansCondensed',
                      fontSize: 18,
                      color: Color(0xFFDAD5C6),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/');
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/search');
              break;
            case 2:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => ChangeNotifierProvider(
                    create: (context) => BookmarksViewModel()..loadBookmarkedContent(),
                    child: const BookmarksScreen(),
                  ),
                ),
              );
              break;
            case 3:
              break;
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFFEBC2F),
        unselectedItemColor: const Color(0xFFDAD5C6),
        backgroundColor: const Color(0xFF212121),
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Главная'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Поиск'),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark_border), label: 'Закладки'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Настройки'),
        ],
      ),
    );
  }
}