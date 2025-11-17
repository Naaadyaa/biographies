import 'package:flutter/material.dart';
import '../models/person.dart';

class PersonDetailScreen extends StatefulWidget {
  final Person person;
  final bool isBookmarked;

  const PersonDetailScreen({
    super.key,
    required this.person,
    this.isBookmarked = false,
  });

  @override
  State<PersonDetailScreen> createState() => _PersonDetailScreenState();
}

class _PersonDetailScreenState extends State<PersonDetailScreen> {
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
        child: Column(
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
                          widget.person.imageUrl,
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
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.person.name,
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
                              widget.person.profession,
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
                              widget.person.shortBio,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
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
                // Иконка "в избранное" 
                Positioned(
                  top: 0,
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

            // Раздел "Детство"
            Text(
              'Детство',
              style: const TextStyle(
                fontFamily: 'SofiaSansCondensed',
                fontWeight: FontWeight.w700,
                fontSize: 24,
                height: 1.0,
                color: Color(0xFFFEBC2F),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Осип Мандельштам родился в 1891 году в Варшаве. Его отец, Эмилий Мандельштам, был купцом первой гильдии, занимался производством перчаток. Он самостоятельно изучал немецкий язык, увлекался германской литературой и философией, в юности жил в Берлине. Мать — Офра Вербловская — занималась музыкой.',
              style: const TextStyle(
                fontFamily: 'SofiaSansCondensed',
                fontWeight: FontWeight.w400,
                fontSize: 18,
                color: Color(0xFFDAD5C6),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
          ],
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