// lib/views/search_screen.dart
import 'package:flutter/material.dart';
import '../services/api_services.dart'; // ApiService
import '../models/writer2.dart';
import '../models/article2.dart';
import '../viewmodels/home_view_model.dart';
import '../widgets/person_card.dart';   // обновлённая карточка писателя
import '../widgets/article_card.dart'; // обновлённая карточка статьи
import 'package:provider/provider.dart';
import '../viewmodels/bookmarks_viewmodel.dart';
import '../views/bookmarks_screen.dart';
import 'home_screen.dart';

enum SearchState { idle, loading, empty, results }
enum FiltersState { loading, loaded, error }

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  SearchState _searchState = SearchState.idle;
  FiltersState _filtersState = FiltersState.loading;
  List<Writer> _writers = [];
  List<Article> _articles = [];
  String _searchQuery = '';
  Map<String, int> _counts = {'articles': 0, 'writers': 0};
  bool _isLoading = false;
  String? _error;

  // --- ФИЛЬТРЫ ---
  List<Filter> _filters = [];
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _loadFilters();
  }

  // Загрузка фильтров из API
  void _loadFilters() async {
    setState(() {
      _filtersState = FiltersState.loading;
    });

    try {
      final tags = await ApiService.fetchSearchTags();

      // Преобразуем полученные теги в фильтры
      final filters = tags.map((tag) => Filter(
        name: _capitalizeFirstLetter(tag),
        apiValue: tag,
        isSelected: false,
      )).toList();

      setState(() {
        _filters = filters;
        _filtersState = FiltersState.loaded;
      });
    } catch (e) {
      print('Ошибка загрузки фильтров: $e');
      setState(() {
        _filtersState = FiltersState.error;
        _filters = []; // Оставляем пустой список
      });
    }
  }

  // Вспомогательная функция для форматирования названия
  String _capitalizeFirstLetter(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  void _performSearch(String query) async {
    debugPrint('-1 CATEGORY $_selectedCategory - QUERY $_searchQuery');

    setState(() {
      _searchState = SearchState.loading;
      if (query.trim().isEmpty) {
        _searchQuery = 'all';
      } else {
        _searchQuery = query;
      }
    });
    try {
      debugPrint('CATEGORY $_selectedCategory - QUERY $_searchQuery');
      String a = _selectedCategory ?? 'all';
      String b = _searchQuery;
      debugPrint(' +1 CATEGORY $a - QUERY $b');
      // Используем новую функцию для получения всех данных
      final Map<String, dynamic> searchResult = await ApiService.fetchSearch(
        category: _selectedCategory,
        query: _searchQuery,
      );

      if (searchResult['success'] == true) {
        setState(() {
          _writers = searchResult['writers'] as List<Writer>;
          _articles = searchResult['articles'] as List<Article>;
          _counts = searchResult['counts'] as Map<String, int>;
          _searchState = (_writers.isEmpty && _articles.isEmpty)
              ? SearchState.empty
              : SearchState.results;
        });

        debugPrint('Поиск завершен успешно:');
        debugPrint('  - Найдено авторов: ${_writers.length}');
        debugPrint('  - Найдено статей: ${_articles.length}');
        debugPrint('  - Счетчики: $_counts');
      } else {
        setState(() {
          _error = searchResult['error'] as String? ?? 'Ошибка поиска';
          _writers = [];
          _articles = [];
          _searchState = (_writers.isEmpty && _articles.isEmpty)
              ? SearchState.empty
              : SearchState.results;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Ошибка при выполнении поиска: $e';
        _writers = [];
        _articles = [];
        _searchState = SearchState.empty;
      });
      debugPrint('Ошибка в _performSearch: $e');
    } finally {
      setState(() {
        if (query.trim().isEmpty) _searchState = SearchState.idle;
        _isLoading = false;
      });
    }

      //Старая заглушка
      /*
      // Получаем писателей по категории и запросу
      final writers = await ApiService.fetchWriters(
        category: _selectedCategory ?? 'all',
        query: _searchQuery,
      );

      // Поиск не через API. Поменять потом использование filteredWriters на writers
      final filteredWriters = writers.where((a) =>
          a.name.toLowerCase().contains(query.toLowerCase())
      ).toList();

      // Для статей пока используем общий список
      final articles = await ApiService.fetchArticles();

      final filteredArticles = articles.where((a) =>
      a.title.toLowerCase().contains(query.toLowerCase()) ||
          (a.description ?? '').toLowerCase().contains(query.toLowerCase())
      ).toList();

      setState(() {
        _writers = filteredWriters;
        _articles = filteredArticles;
        _searchState = (_writers.isEmpty && _articles.isEmpty)
            ? SearchState.empty
            : SearchState.results;
      });
    } catch (e) {
      print('Ошибка поиска: $e');
      setState(() {
        _searchState = SearchState.empty;
        _writers = [];
        _articles = [];
      });
    }

       */
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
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
                  cursorColor: Color(0xFFFEBC2F),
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

            // Отображение состояния загрузки фильтров
            if (_filtersState == FiltersState.loading)
              SizedBox(
                height: 44,
                child: Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: const Color(0xFFFEBC2F),
                    ),
                  ),
                ),
              )
            else if (_filtersState == FiltersState.error)
              SizedBox(
                height: 44,
                child: Center(
                  child: Text(
                    'Ошибка загрузки категорий',
                    style: TextStyle(
                      fontFamily: 'SofiaSansCondensed',
                      fontSize: 16,
                      color: const Color(0xFFFEBC2F),
                    ),
                  ),
                ),
              )
            else if (_filters.isNotEmpty)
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
                              _selectedCategory = filter.isSelected
                                  ? null
                                  : filter.apiValue;
                              for (var f in _filters) {
                                f.isSelected = (f.apiValue == _selectedCategory);
                              }
                            });
                            debugPrint('_selectedCategory $_selectedCategory - _searchQuery $_searchQuery');
                            _performSearch(_searchQuery);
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
                )
              else
                SizedBox(
                  height: 44,
                  child: Center(
                    child: Text(
                      'Нет доступных категорий',
                      style: TextStyle(
                        fontFamily: 'SofiaSansCondensed',
                        fontSize: 16,
                        color: const Color(0xFFFEBC2F),
                      ),
                    ),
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

            // ЗАГРУЗКА
            if (_searchState == SearchState.loading)
              const Expanded(
                child: Center(child: CircularProgressIndicator(color: Color(0xFFFEBC2F))),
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
                        'По запросу «$_searchQuery | $_selectedCategory» ничего не найдено',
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
            if (_searchState == SearchState.results)
              Expanded(
                child: ListView(
                  children: [
                    // Биографии
                    if (_writers.isNotEmpty) ...[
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
                        height: 170,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _writers.length,
                          itemBuilder: (context, index) {
                            final writer = _writers[index];
                            return WriterCard(
                              writer: writer,
                              onToggleFavorite: () {
                                // Просто обновляем локально — в будущем можно сохранять на сервер
                                setState(() {
                                  writer.isFavorite = !writer.isFavorite;
                                });
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                    // Статьи
                    if (_articles.isNotEmpty) ...[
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
                          itemCount: _articles.length,
                          itemBuilder: (context, index) {
                            final article = _articles[index];
                            return ArticleCard(
                              article: article,
                              onToggleFavorite: () {
                                setState(() {
                                  article.isFavorite = !article.isFavorite;
                                });
                              },
                            );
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
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => ChangeNotifierProvider(
                    create: (context) => HomeViewModel()..loadData(),
                    child: const HomeScreen(),
                  ),
                ),
              );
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
              Navigator.pushNamed(context, '/settings');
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

class Filter {
  final String name;
  final String apiValue;
  bool isSelected;

  Filter({required this.name, required this.apiValue, this.isSelected = false});
}