// lib/widgets/writer_card_new.dart
import 'package:flutter/material.dart';
import '../models/writer2.dart';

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
        // TODO: навигация к деталям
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
                          child: const Center(child: Icon(Icons.error)),
                        );
                      },
                    ),
                    /*
                    child: Image.network(
                      writer.image,
                      width: cardSize,
                      height: cardSize,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: cardSize,
                          height: cardSize,
                          color: Colors.grey[300],
                          child: const Center(child: Icon(Icons.person, size: 48)),
                        );
                      },
                    ), */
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
                    onPressed: onToggleFavorite,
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
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}