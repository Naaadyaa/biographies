// lib/views/bookmarks_screen_old.dart
import 'package:flutter/material.dart';
import '../models/person.dart';
import '../models/article.dart';
import '../widgets/person_card_old.dart';
import '../widgets/article_card_old.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  List<dynamic> _bookmarkedItems = [];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() {
        _bookmarkedItems = [
          Person(
            id: '1',
            name: 'Александр Пушкин',
            profession: 'Поэт',
            shortBio: 'Основоположник новой русской литературы.',
            imageUrl: 'assets/pushkin.jpg',
          ),
          Person(
            id: '2',
            name: 'Марина Цветаева',
            profession: 'Поэтесса',
            shortBio: 'Одна из крупнейших поэтесс XX века.',
            imageUrl: 'assets/tsvetaeva.jpg',
          ),
          Person(
            id: '3',
            name: 'Борис Пастернак',
            profession: 'Поэт, романист',
            shortBio: 'Автор «Доктора Живаго».',
            imageUrl: 'assets/pasternak.jpg',
          ),
          Article(
            id: '1',
            title: 'Пушкин и декабристы',
            imageUrl: 'assets/1.jpg',
          ),
          Article(
            id: '2',
            title: 'Поэзия как протест',
            imageUrl: 'assets/2.jpg',
          ),
        ];
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Закладки'),
        titleTextStyle: const TextStyle(
          fontFamily: 'SofiaSansCondensed',
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Color(0xFFDAD5C6),
        ),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: const Color(0xFFDAD5C6),
        centerTitle: false,
      ),
      body: Container(
        color: const Color(0xFF1E1E1E),
        padding: const EdgeInsets.all(16),
        child: _bookmarkedItems.isEmpty
            ? _buildEmptyState()
            : _buildContentState(),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/');
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/search');
              break;
            case 2:
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/settings');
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Здесь ничего нет',
            style: TextStyle(
              fontFamily: 'SofiaSansCondensed',
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: const Color(0xFFFEBC2F),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Добавьте понравившийся материал в избранное,\nнажав на закладку, и он отобразится в этом окне',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'SofiaSansCondensed',
              fontSize: 18,
              color: const Color(0xFFDAD5C6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentState() {
    return ListView(
      shrinkWrap: false, 
      children: [
        // Биографии
        if (_bookmarkedItems.any((e) => e is Person)) ...[
          const Text(
            'Биографии',
            style: TextStyle(
              fontFamily: 'SofiaSansCondensed',
              fontSize: 21,
              fontWeight: FontWeight.w400,
              color: Color(0xFFDAD5C6),
            ),
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 2,
              mainAxisSpacing: 8,
              childAspectRatio: 0.75,
            ),
            itemCount: _bookmarkedItems.where((e) => e is Person).length,
            itemBuilder: (context, index) {
              final person = _bookmarkedItems.where((e) => e is Person).elementAt(index) as Person;
              return WriterCard(person: person, isBookmarked: true);
            },
          ),
          const SizedBox(height: 32),
        ],

        // Статьи 
        if (_bookmarkedItems.any((e) => e is Article)) ...[
          const Text(
            'Статьи',
            style: TextStyle(
              fontFamily: 'SofiaSansCondensed',
              fontSize: 21,
              fontWeight: FontWeight.w400,
              color: Color(0xFFDAD5C6),
            ),
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(), // ← только внутри GridView
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 0,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
            ),
            itemCount: _bookmarkedItems.where((e) => e is Article).length,
            itemBuilder: (context, index) {
              final article = _bookmarkedItems.where((e) => e is Article).elementAt(index) as Article;
              return ArticleCard(article: article, isBookmarked: true);
            },
          ),
        ],
      ],
    );
  }
}