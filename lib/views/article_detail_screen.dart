// lib/views/article_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/api_services.dart';
import '../models/article2.dart';
import '../viewmodels/bookmarks_viewmodel.dart';
import '../widgets/markdown_parser.dart';
import '../services/reading_progress_service.dart';
import '../viewmodels/home_view_model.dart';
import 'bookmarks_screen.dart';

class ArticleDetailScreen extends StatefulWidget {
  final int articleId;

  const ArticleDetailScreen({Key? key, required this.articleId}) : super(key: key);

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  late Future<ArticleDetail> _articleFuture;
  late ScrollController _scrollController;
  double _lastSavedProgress = 0.0;
  bool _endReached = false;

  @override
  void initState() {
    super.initState();
    _articleFuture = ApiService.fetchArticleById(widget.articleId);
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    if (maxScroll <= 0) return;

    final current = _scrollController.position.pixels;
    final progress = current / maxScroll;

    // Сохраняем прогресс локально (не чаще чем каждые 5%)
    if (progress > 0.05 && _lastSavedProgress < progress - 0.05) {
      ReadingProgressService.saveProgressArticle(widget.articleId, progress);
      _lastSavedProgress = progress;
    }

    // Достигли конца — помечаем как прочитано
    if (progress >= 0.95 && !_endReached) {
      _endReached = true;
      ReadingProgressService.markAsReadArticle(widget.articleId);

      // Отправляем на сервер
      Future.microtask(() async {
        try {
          await ApiService.updateReadingProgress('article', widget.articleId, 1.0);
        } catch (e) {
          debugPrint('Не удалось обновить прогресс статьи: $e');
        }
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Статья прочитана!'),
            backgroundColor: Colors.green.withOpacity(0.8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    }
  }

  Future<void> _toggleFavorite(ArticleDetail article) async {
    final homeViewModel = Provider.of<HomeViewModel>(context, listen: false);
    homeViewModel.toggleArticleFavorite(article.id);

    // Обновляем локально (для мгновенного отклика)
    setState(() {
      article.isFavorite = !article.isFavorite;
    });

    // Синхронизируем с сервером
    try {
      await ApiService.toggleArticleFavorite(article.id, article.isFavorite);
    } catch (e) {
      // Откатываем при ошибке
      setState(() {
        article.isFavorite = !article.isFavorite;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Не удалось сохранить в избранное')),
        );
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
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

            // Восстанавливаем позицию прокрутки после отрисовки
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (_scrollController.hasClients) {
                ReadingProgressService.getProgressArticle(widget.articleId).then((progress) {
                  if (progress > 0 && _scrollController.hasClients) {
                    final target = _scrollController.position.maxScrollExtent * progress;
                    if (target.isFinite) {
                      _scrollController.jumpTo(target);
                      _lastSavedProgress = progress;
                    }
                  }
                });
              }
            });

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        article.image,
                        width: double.infinity,
                        height: 200,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: double.infinity,
                            height: 200,
                            color: Colors.grey[700],
                            child: const Center(child: Icon(Icons.image, color: Colors.grey)),
                          );
                        },
                      ),
                    ),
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
                    // Заголовок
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
                    // Иконка избранного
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
                Expanded(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    child: MarkdownParser(content: article.content),
                  ),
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