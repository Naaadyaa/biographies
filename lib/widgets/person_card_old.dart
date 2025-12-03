// lib/widgets/person_card_old.dart
import 'package:flutter/material.dart';
import '../models/person.dart';

class WriterCard extends StatefulWidget {
  final Person person;
  final bool isBookmarked;

  const WriterCard({
    super.key,
    required this.person,
    this.isBookmarked = false,
  });

  @override
  State<WriterCard> createState() => _WriterCardState();
}

class _WriterCardState extends State<WriterCard> {
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.isBookmarked;
  }

  @override
  Widget build(BuildContext context) {
    
    const double cardSize = 110;

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/person',
          arguments: widget.person,
        );
      },
      child: Container(
        width: cardSize,
        margin: const EdgeInsets.only(right: 12), 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                // Приглушённое крупное фото
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      Colors.black.withOpacity(0.3),
                      BlendMode.darken,
                    ),
                    child: Image.asset(
                      widget.person.imageUrl,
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
                    ),
                  ),
                ),
                // Иконка "в избранное" 
                Positioned(
                  top: 4,
                  right: 0,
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
            const SizedBox(height: 6),
            Text(
              widget.person.name,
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