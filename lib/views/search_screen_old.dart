// lib/views/search_screen_old.dart
import 'package:flutter/material.dart';
import '../models/person.dart';
import '../models/article.dart';
import '../widgets/person_card_old.dart';
import '../widgets/article_card_old.dart';



enum SearchState { idle, empty, results }


class Filter {
  final String name;
  bool isSelected;

  Filter({required this.name, this.isSelected = false});
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  SearchState _searchState = SearchState.idle;
  List<dynamic> _results = [];
  String _searchQuery = '';

  // --- ФИЛЬТРЫ ---
  final List<Filter> _filters = [
    Filter(name: 'Поэты'),
    Filter(name: 'Учёные'),
    Filter(name: 'Актёры'),
    Filter(name: 'Фильмы'),
    Filter(name: 'Музыканты'),
  ];

  // --- МОК-ДАННЫЕ ---
  final List<Person> _mockPersons = [
    Person(
      id: '1',
      name: 'Александр Пушкин',
      profession: 'Поэт',
      shortBio: 'Величайший русский поэт, основоположник новой русской литературы.',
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
      name: 'Дмитрий Менделеев',
      profession: 'Учёный-химик',
      shortBio: 'Создатель периодической таблицы химических элементов.',
      imageUrl: 'assets/mendeleev.jpg',
    ),
  ];

  final List<Article> _mockArticles = [
    Article(
      id: '1',
      title: 'Пушкин и декабристы',
      imageUrl: 'assets/1.jpg',
    ),
    Article(
      id: '2',
      title: 'Цветаева: поэзия как исповедь',
      imageUrl: 'assets/2.jpg',
    ),
  ];

  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _searchState = SearchState.idle;
        _results.clear();
        _searchQuery = '';
      });
      return;
    }

    // Фильтрация по биографиям
    final persons = _mockPersons.where((p) {
      return p.name.toLowerCase().contains(query.toLowerCase()) ||
             p.profession.toLowerCase().contains(query.toLowerCase());
    }).toList();

    // Фильтрация по статьям
    final articles = _mockArticles.where((a) {
      return a.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    setState(() {
      _searchQuery = query;
      _results = [...persons, ...articles];
      _searchState = _results.isEmpty ? SearchState.empty : SearchState.results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Поиск'),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Поле поиска
            Theme(
              data: Theme.of(context).copyWith(
                textSelectionTheme: const TextSelectionThemeData(
                  cursorColor: Color(0xFFFEBC2F), // ← ЖЁЛТЫЙ КУРСОР
                ),
              ),
              child: TextField(
                onChanged: _performSearch,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, color: Color(0xFFDAD5C6)),
                  hintText: 'Введите ключевые слова',
                  hintStyle: const TextStyle(
                    fontFamily: 'SofiaSansCondensed',
                    fontSize: 16,
                    color: Color(0xFFDAD5C6),
                  ),
                  filled: true,
                  fillColor: const Color(0xFF333333),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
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
            const SizedBox(height: 32),

            // Фильтры
           const Text(
             'Категории',
             style: TextStyle(
              fontFamily: 'SofiaSansCondensed',
              fontSize: 21,
              fontWeight: FontWeight.w400,
              color: Color(0xFFDAD5C6),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 44,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              itemBuilder: (context, index) {
                final filter = _filters[index];
                return Padding(
                  padding: EdgeInsets.only(right: index == _filters.length - 1 ? 0 : 12),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        if (filter.isSelected) {
                          // Если уже выбрана — выключаем
                          filter.isSelected = false;
                        } else {
                          // Иначе — включаем её, остальные выключаем
                          for (var f in _filters) {
                            f.isSelected = false;
                          }
                          filter.isSelected = true;
                        }
                      });
                      // В будущем: перезапустить поиск с учётом выбранного фильтра
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: filter.isSelected
                            ? const Color(0xFFFEBC2F)
                            : const Color(0xFF333333),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Center(
                        child: Text(
                          filter.name,
                          style: TextStyle(
                            fontFamily: 'SofiaSansCondensed',
                            fontSize: 18,
                            fontWeight: filter.isSelected ? FontWeight.w700 : FontWeight.w400,
                            color: filter.isSelected
                                ? const Color(0xFF1E1E1E)
                                : const Color(0xFFDAD5C6),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
            const SizedBox(height: 24),

            // ПУСТО (ничего не введено)
            if (_searchState == SearchState.idle)
              Expanded(
                child: Center(
                  child: Text(
                    'Введите ключевые слова',
                    style: TextStyle(
                      fontFamily: 'SofiaSansCondensed',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFFEBC2F),
                    ),
                  ),
                ),
              ),

            // НЕ НАЙДЕНО
            if (_searchState == SearchState.empty)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Пустота',
                        style: TextStyle(
                          fontFamily: 'SofiaSansCondensed',
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFFFEBC2F),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'По запросу «$_searchQuery» ничего не найдено',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'SofiaSansCondensed',
                          fontSize: 16,
                          color: const Color(0xFFDAD5C6),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            // РЕЗУЛЬТАТЫ
            if (_searchState == SearchState.results && _results.isNotEmpty)
              Expanded(
                child: ListView(
                  children: [
                    // Биографии
                    if (_results.any((e) => e is Person)) ...[
                      const Text(
                        'Биографии',
                        style: TextStyle(
                          fontFamily: 'SofiaSansCondensed',
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFFEBC2F),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 150,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _results.where((e) => e is Person).length,
                          itemBuilder: (context, index) {
                            final person = _results.where((e) => e is Person).elementAt(index) as Person;
                            return WriterCard(person: person, isBookmarked: false);
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                    // Статьи
                    if (_results.any((e) => e is Article)) ...[
                      const Text(
                        'Статьи',
                        style: TextStyle(
                          fontFamily: 'SofiaSansCondensed',
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFFEBC2F),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 160,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _results.where((e) => e is Article).length,
                          itemBuilder: (context, index) {
                            final article = _results.where((e) => e is Article).elementAt(index) as Article;
                            return ArticleCard(article: article);
                          },
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/');
              break;
            case 2:
              Navigator.pushNamed(context, '/bookmarks');
              break;
            case 3:
              Navigator.pushNamed(context, '/settings');
            default:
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