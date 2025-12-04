// lib/views/article_detail_screen_old.dart
import 'package:flutter/material.dart';
import '../models/article.dart';

class ArticleDetailScreen extends StatefulWidget {
  final Article article;
  final bool isBookmarked;

  const ArticleDetailScreen({
    super.key,
    required this.article,
    this.isBookmarked = false,
  });

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.isBookmarked;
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Фоновое изображение + заголовок + иконка избранного
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      widget.article.imageUrl,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: double.infinity,
                          height: 200,
                          color: Colors.grey[800],
                          child: const Center(child: Icon(Icons.image, size: 48)),
                        );
                      },
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.7),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    right: 48,
                    child: Text(
                      widget.article.title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'SofiaSansCondensed',
                        fontWeight: FontWeight.w700,
                        fontSize: 24,
                        color: Color(0xFFFEBC2F),
                        height: 1.3,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      visualDensity: VisualDensity.compact,
                      icon: Icon(
                        _isBookmarked
                            ? Icons.bookmark
                            : Icons.bookmark_border,
                        color: _isBookmarked
                            ? const Color(0xFFFEBC2F)
                            : const Color(0xFFEEECE3),
                        size: 24,
                      ),
                      onPressed: () {
                        setState(() {
                          _isBookmarked = !_isBookmarked;
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Тема декабристов, офицеров, восставших против царской власти, целевым ощущением каверзность своего вопроса. Это проблема серьезного мировоззренческого выбора, отношения к нравственным, моральным устоям, благородства и человеческой верности. Это тема высокой человеческой трагедии.',
                style: const TextStyle(
                  fontFamily: 'SofiaSansCondensed',
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: Color(0xFFDAD5C6),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  'Александр Пушкин',
                  style: const TextStyle(
                    fontFamily: 'SofiaSansCondensed',
                    fontWeight: FontWeight.w700,
                    fontSize: 21,
                    color: Color(0xFFFEBC2F),
                    height: 1.3,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Отношения Пушкина с членами тайных кружков обросли мифами еще до Восстания 1825 года. Сразу после окончания лицея поэт был принят в литературное общество «Арзамас», где общался с будущими заговорщиками. Их социальным идеям он, безусловно, сочувствовал, да и сам славился своими антимонархическими эпиграммами и выходками, однако не готов был принимать стремления к насильственной смене власти.', 
                style: const TextStyle(
                  fontFamily: 'SofiaSansCondensed',
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: Color(0xFFDAD5C6),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Существует почти анекдотический рассказ о том, что поэт, отбывавший ссылку в Михайловском, выехал в Петербург сразу после того, как узнал о смерти Александра I. Но это лишь легенда.',
                style: const TextStyle(
                  fontFamily: 'SofiaSansCondensed',
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: Color(0xFFDAD5C6),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24), // ← добавьте отступ вниз, чтобы текст не прилипал к навигации
            ],
          ),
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