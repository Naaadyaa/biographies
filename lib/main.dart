import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/home_view_model.dart';
import 'views/home_screen.dart';
import 'views/person_detail_screen.dart'; 
import 'models/person.dart';      
import 'views/search_screen.dart';    
import 'views/bookmarks_screen.dart';     
import 'views/settings_screen.dart';  
import 'views/article_detail_screen.dart';  
import 'models/article.dart';
import 'views/register_screen.dart';  
import 'views/login_screen.dart';  
import 'repositories/auth_repository.dart';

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
        '/person': (context) => PersonDetailScreen(
              person: ModalRoute.of(context)!.settings.arguments as Person,
            ),
        '/article': (context) => ArticleDetailScreen(
            article: ModalRoute.of(context)?.settings.arguments as Article,
            isBookmarked: false,
          ),
        '/search': (context) => const SearchScreen(),
        '/bookmarks': (context) => const BookmarksScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}