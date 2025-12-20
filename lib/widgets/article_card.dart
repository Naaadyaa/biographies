import 'package:biographies_app/views/article_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/article2.dart';
import '../services/api_services.dart';
import '../viewmodels/home_view_model.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  final VoidCallback onToggleFavorite;

  const ArticleCard({
    super.key,
    required this.article,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    const double cardWidth = 230;
    const double cardHeight = 160;

    return GestureDetector(
      onTap: () {
        //Navigator.pushNamed(context, '/article_detail', arguments: article.id);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ArticleDetailScreen(articleId: article.id),
          ),
        ).then((_) {
          // После возврата — перезагрузить данные на HomeScreen
          Provider.of<HomeViewModel>(context, listen: false).loadData();
        });
      },
      child: Container(
        width: cardWidth,
        margin: const EdgeInsets.only(right: 12),
        child: Stack(
          children: [
            // Картинка статьи
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              /*
              child: Image.asset(
                article.image,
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
               */
              child: Image.network(
                article.image,
                width: cardWidth,
                height: cardHeight,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    width: cardWidth,
                    height: cardHeight,
                    color: Colors.grey[300],
                    child: const Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: cardWidth,
                    height: cardHeight,
                    color: Colors.grey[700],
                    child: const Center(child: Icon(Icons.error)),
                  );
                },
              ),
            ),
            // Градиент для читаемости текста
            /*
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      const Color(0xFF3A3A3A), // Colors.black.withOpacity(0.4),
                      const Color(0xFF2A2A2A), // Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
              ),
            ),*/
            // Заголовок статьи
            Positioned(
              top: 12,
              left: 12,
              right: 36,
              child: Text(
                article.title,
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
                  article.isFavorite
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                  color: article.isFavorite
                      ? const Color(0xFFFEBC2F)
                      : const Color(0xFFEEECE3),
                  size: 18,
                ),
                onPressed: () async {
                  //article.isFavorite =! article.isFavorite;
                  onToggleFavorite();

                  try {
                    await ApiService.toggleArticleFavorite(
                      article.id,
                      article.isFavorite,
                    );
                  } catch (e) {
                    //article.isFavorite =! article.isFavorite;
                    onToggleFavorite();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Не удалось сохранить в избранное')),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}