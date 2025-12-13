// lib/views/writer_detail_screen.dart
import 'package:flutter/material.dart';
import '../services/api_services.dart';
import '../models/writer2.dart';
import '../widgets/markdown_parser.dart'; // парсер
import '../services/reading_progress_service.dart';

class WriterDetailScreen extends StatefulWidget {
  const WriterDetailScreen({super.key});

  @override
  State<WriterDetailScreen> createState() => _WriterDetailScreenState();
}

class _WriterDetailScreenState extends State<WriterDetailScreen> {
  late Future<WriterDetail> _writerFuture;
  late ScrollController _scrollController;
  double _lastSavedProgress = 0.0;
  bool _endReached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is! int) {
      throw Exception('WriterDetailScreen requires an int ID as argument');
    }
    _writerFuture = ApiService.fetchWriterById(args);
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    if (maxScroll <= 0) return;

    final current = _scrollController.position.pixels;
    final progress = current / maxScroll;

    // Сохраняем прогресс (не чаще чем каждые 5%)
    if (progress > 0.05 && _lastSavedProgress < progress - 0.05) {
      final args = ModalRoute.of(context)?.settings.arguments as int;
      ReadingProgressService.saveProgressWriter(args, progress);
      _lastSavedProgress = progress;
    }

    // Достигли конца
    if (progress >= 0.95 && !_endReached) {
      _endReached = true;
      final args = ModalRoute.of(context)?.settings.arguments as int;
      // Отправляем на сервер
      Future.microtask(() async {
        try {
          await ApiService.updateReadingProgress('writer', args, 1.0);
        } catch (e) {
          debugPrint('Не удалось обновить прогресс биографии: $e');
        }
      });

      ReadingProgressService.markAsReadWriter(args);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Материал прочитан!'),
          backgroundColor: Colors.green.withOpacity(0.8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }

  Future<void> _toggleFavorite(WriterDetail writer) async {
    final newState = !writer.isFavorite;
    setState(() {
      writer.isFavorite = newState;
    });

    try {
      await ApiService.toggleWriterFavorite(writer.id, newState);
    } catch (e) {
      // Откат при ошибке
      setState(() {
        writer.isFavorite = !newState;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Не удалось сохранить в избранное')),
      );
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
    final args = ModalRoute.of(context)?.settings.arguments as int?;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Биография'),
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
        child: FutureBuilder<WriterDetail>(
          future: _writerFuture,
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

            final writer = snapshot.data!;

            // После первой отрисовки восстанавливаем позицию
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (_scrollController.hasClients && args != null) {
                ReadingProgressService.getProgressWriter(args).then((progress) {
                  if (progress > 0) {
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
                    Padding(
                      padding: const EdgeInsets.only(right: 36),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              writer.image,
                              width: 160,
                              height: 160,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 160,
                                  height: 160,
                                  color: Colors.grey[800],
                                  child: const Icon(Icons.person, size: 48, color: Colors.grey),
                                );
                              },
                            ),
                            /*
                            child: Image.network(
                              writer.image,
                              width: 160,
                              height: 160,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 160,
                                  height: 160,
                                  color: Colors.grey[800],
                                  child: const Icon(Icons.person, size: 48, color: Colors.grey),
                                );
                              },
                            ), */
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  writer.name,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontFamily: 'SofiaSansCondensed',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 24,
                                    height: 1.2,
                                    color: Color(0xFFFEBC2F),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  writer.occupation,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontFamily: 'SofiaSansCondensed',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 18,
                                    color: Color(0xFFDAD5C6),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  writer.country,
                                  maxLines: 1,
                                  style: const TextStyle(
                                    fontFamily: 'SofiaSansCondensed',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 18,
                                    color: Color(0xFFDAD5C6),
                                    height: 1.4,
                                  ),
                                ),
                                Text(
                                  writer.lifespan,
                                  maxLines: 1,
                                  style: const TextStyle(
                                    fontFamily: 'SofiaSansCondensed',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 18,
                                    color: Color(0xFFDAD5C6),
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 8,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                        icon: Icon(
                          writer.isFavorite
                              ? Icons.bookmark
                              : Icons.bookmark_border,
                          color: writer.isFavorite
                              ? const Color(0xFFFEBC2F)
                              : const Color(0xFFEEECE3),
                          size: 24,
                        ),
                        onPressed: () => _toggleFavorite(writer),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Парсинг контента
                Expanded(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    child: MarkdownParser(content: writer.content),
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