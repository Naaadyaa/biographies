import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/home_view_model.dart';
import 'views/home_screen.dart';
import 'views/writer_detail_screen.dart';
import 'models/writer2.dart';
import 'views/search_screen.dart';
import 'views/bookmarks_screen.dart';
import 'views/settings_screen.dart';  
import 'views/article_detail_screen.dart';
import 'models/article2.dart';
import 'views/register_screen.dart';  
import 'views/login_screen.dart';  
import 'repositories/auth_repository_test.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  bool isLoggedIn = await AuthRepository().isLoggedIn();
  runApp(
    ChangeNotifierProvider(
      create: (_) => HomeViewModel(),
      child: MyApp( // ← передаём маршрут
        initialRoute: isLoggedIn ? '/' : '/login',
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final String initialRoute; // ← принимаем

  const MyApp({super.key, required this.initialRoute}); // ← принимаем

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Биографий',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),
          foregroundColor: Colors.white,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF212121),
          selectedItemColor: Color(0xFFFEBC2F),
          unselectedItemColor: Color(0xFFDAD5C6),
        ),
      ),
      // home: const HomeScreen(), ← УДАЛЕН
      initialRoute: initialRoute, // ← используем переданный маршрут
      routes: {
        '/': (context) => const HomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        //'/writer_detail': (context) => const WriterDetailScreen(),
        //'/article_detail': (context) => const ArticleDetailScreen(),
        '/search': (context) => const SearchScreen(),
        '/bookmarks': (context) => const BookmarksScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/writer_detail':
            final args = settings.arguments;
            if (args is int) {
              return MaterialPageRoute(
                builder: (context) => WriterDetailScreen(writerId: args),
              );
            }
            // Если аргументы неверного типа — можно показать ошибку
            return MaterialPageRoute(
              builder: (context) => const Scaffold(
                body: Center(child: Text('Неверный ID писателя')),
              ),
            );
        // Аналогично для article_detail, если нужно

          case '/article_detail':
            final args = settings.arguments;
            if (args is int) {
              return MaterialPageRoute(
                builder: (context) => ArticleDetailScreen(articleId: args),
              );
            }
            return MaterialPageRoute(
              builder: (context) => const Scaffold(
                body: Center(child: Text('Неверный ID статьи')),
              ),
            );
          default:
            return null; // маршруты из `routes` обрабатываются автоматически
        }
      },
    );
  }
}