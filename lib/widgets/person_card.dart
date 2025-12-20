// lib/widgets/writer_card_new.dart
import 'package:biographies_app/views/writer_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/writer2.dart';
import '../services/api_services.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

import '../viewmodels/home_view_model.dart';

class WriterCard extends StatelessWidget {
  final Writer writer;
  final VoidCallback onToggleFavorite;

  const WriterCard({
    super.key,
    required this.writer,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    const double cardSize = 120;
    return GestureDetector(
      onTap: () {
        //Navigator.pushNamed(context, '/writer_detail', arguments: writer.id);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WriterDetailScreen(writerId: writer.id),
          ),
        ).then((_) {
          // После возврата — перезагрузить данные на HomeScreen
          Provider.of<HomeViewModel>(context, listen: false).loadData();
        });
      },
      child: Container(
        width: cardSize,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      Colors.black.withOpacity(0.3),
                      BlendMode.darken,
                    ),
                    /*
                    child: Image.asset(
                      writer.image,
                      width: cardSize,
                      height: cardSize,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: cardSize,
                          height: cardSize,
                          color: Colors.grey[300],
                          child: const Center(child: Icon(Icons.person)),
                        );
                      },
                    ),

                     */

                    child: Image.network(
                      writer.image,
                      width: cardSize,
                      height: cardSize,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        debugPrint('PICTURE ERROR $error');
                        return Container(
                          width: cardSize,
                          height: cardSize,
                          color: Colors.grey[300],
                          child: const Center(child: Icon(Icons.person, size: 48)),
                        );
                      },
                    ),
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 0,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    icon: Icon(
                      writer.isFavorite ? Icons.bookmark : Icons.bookmark_border,
                      color: writer.isFavorite ? const Color(0xFFFEBC2F) : const Color(0xFFEEECE3),
                      size: 18,
                    ),
                    onPressed: () async {
                      // Меняем локальный статус
                      //writer.isFavorite =! writer.isFavorite;
                      // Вызываем обновление UI (через ViewModel или setState)
                      onToggleFavorite();
                      // Отправляем запрос к API
                      try {
                        await ApiService.toggleWriterFavorite(
                        writer.id,
                        writer.isFavorite,
                      );
                      } catch (e) {
                        // При ошибке — возвращаем старое значение
                        //writer.isFavorite = !writer.isFavorite;
                        onToggleFavorite();
                        // Можно показать Snackbar
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Не удалось сохранить в избранное')),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              writer.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'SofiaSansCondensed',
                fontWeight: FontWeight.w400,
                fontSize: 16,
                color: Color(0xFFDAD5C6),
                height: 1.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}