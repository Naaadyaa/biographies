// lib/views/article_detail_screen.dart
import 'package:flutter/material.dart';
import '../services/api_services.dart';
import '../models/article2.dart';
import '../widgets/markdown_parser.dart'; // ← ваш парсер с центрированием заголовков

class ArticleDetailScreen extends StatefulWidget {
  const ArticleDetailScreen({super.key});

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  late Future<ArticleDetail> _articleFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is! int) {
      throw Exception('ArticleDetailScreen requires an int ID as argument');
    }
    _articleFuture = ApiService.fetchArticleById(args);
  }

  Future<void> _toggleFavorite(ArticleDetail article) async {
    final newState = !article.isFavorite;
    setState(() {
      article.isFavorite = newState;
    });

    try {
      await ApiService.toggleArticleFavorite(article.id, newState);
    } catch (e) {
      setState(() {
        article.isFavorite = !newState;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Не удалось сохранить в избранное')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Статья'),
        titleTextStyle: const TextStyle(
          fontFamily: 'SofiaSansCondensed',
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Color(0xFFDAD5C6),
        ),
        backgroundColor: const Color(0xFF212121),
        foregroundColor: const Color(0xFFDAD5C6),
        centerTitle: false,
      ),
      body: Container(
        color: const Color(0xFF212121),
        padding: const EdgeInsets.all(16),
        child: FutureBuilder<ArticleDetail>(
          future: _articleFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator(color: Color(0xFFFEBC2F)));
            }
            if (snapshot.hasError || !snapshot.hasData) {
              return Center(
                child: Text(
                  'Ошибка загрузки: ${snapshot.error}',
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }

            final article = snapshot.data!;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // === ФОТО С ЗАГОЛОВКОМ СВЕРХУ ===
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        article.image, // ← локальный путь: assets/...
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: double.infinity,
                            height: 200,
                            color: Colors.grey[800],
                            child: const Center(child: Icon(Icons.image, color: Colors.grey)),
                          );
                        },
                      ),
                    ), /*
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        article.image,
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: double.infinity,
                            height: 200,
                            color: Colors.grey[800],
                            child: const Center(child: Icon(Icons.image, color: Colors.grey)),
                          );
                        },
                      ),
                    ), */
                    // Градиент для читаемости
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: const LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black54,
                              Colors.black38,
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Заголовок статьи — поверх изображения
                    Positioned(
                      top: 16,
                      left: 16,
                      right: 40,
                      child: Text(
                        article.title,
                        textAlign: TextAlign.left,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'SofiaSansCondensed',
                          fontWeight: FontWeight.w700,
                          fontSize: 22,
                          color: Color(0xFFFEBC2F),
                          height: 1.2,
                        ),
                      ),
                    ),
                    // Иконка "избранное"
                    Positioned(
                      top: 12,
                      right: 12,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                        icon: Icon(
                          article.isFavorite
                              ? Icons.bookmark
                              : Icons.bookmark_border,
                          color: article.isFavorite
                              ? const Color(0xFFFEBC2F)
                              : const Color(0xFFEEECE3),
                          size: 24,
                        ),
                        onPressed: () => _toggleFavorite(article),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // === ОПИСАНИЕ ===
                Text(
                  article.description ?? '',
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    fontFamily: 'SofiaSansCondensed',
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: Color(0xFFDAD5C6),
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 24),

                // === ОСНОВНОЙ КОНТЕНТ ===
                Expanded(
                  child: MarkdownParser(content: article.content),
                ),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/');
              break;
            case 1:
              Navigator.pushNamed(context, '/search');
              break;
            case 2:
              Navigator.pushNamed(context, '/bookmarks');
              break;
            case 3:
              Navigator.pushNamed(context, '/settings');
              break;
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFDAD5C6),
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