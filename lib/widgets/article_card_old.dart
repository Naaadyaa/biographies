// lib/widgets/article_card_old.dart
import 'package:flutter/material.dart';
import '../models/article.dart'; 

class ArticleCard extends StatefulWidget {
  final Article article; // ← МЕНЯЕМ: принимаем ВЕСЬ объект
  final bool isBookmarked;

  const ArticleCard({
    super.key,
    required this.article, // ← МЕНЯЕМ
    this.isBookmarked = false,
  });

  @override
  State<ArticleCard> createState() => _ArticleCardState();
}

class _ArticleCardState extends State<ArticleCard> {
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.isBookmarked;
  }

  @override
  Widget build(BuildContext context) {
    const double cardWidth = 230;
    const double cardHeight = 160;

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/article',
          arguments: widget.article, 
        );
      },
      child: Container(
        width: cardWidth,
        margin: const EdgeInsets.only(right: 12),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                widget.article.imageUrl,
                width: cardWidth,
                height: cardHeight,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: cardWidth,
                    height: cardHeight,
                    color: Colors.grey[300],
                    child: const Center(child: Icon(Icons.error)),
                  );
                },
              ),
            ),
            // Градиент для читаемости текста
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.3),
                      Colors.black.withOpacity(0.6),
                    ],
                  ),
                ),
              ),
            ),
            // Заголовок статьи 
            Positioned(
              top: 12,
              left: 12,
              right: 36,
              child: Text(
                widget.article.title, 
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.left,
                style: const TextStyle(
                  fontFamily: 'SofiaSansCondensed',
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: Color(0xFFFEBC2F),
                  height: 1.3,
                ),
              ),
            ),
            // Иконка "в избранное"
            Positioned(
              top: 6,
              right: 6,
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
                  size: 18,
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
      ),
    );
  }
}