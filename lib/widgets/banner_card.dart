import 'package:flutter/material.dart';

class BannerCard extends StatefulWidget {
  const BannerCard({super.key});

  @override
  State<BannerCard> createState() => _BannerCardState();
}

class _BannerCardState extends State<BannerCard> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;

  // Данные для слайдов
  final List<Map<String, String>> _slides = [
    {
      'quote': 'Только детские книги читать\nТолько детские думы лелеять',
      'author': 'Арсений Тарковский',
      'source': 'Из стихотворения «Жизнь, в которой я не участвую»',
      'image': 'assets/banner.jpg',
    },
    {
      'quote': 'Поэзия — это когда слова\nГоворят больше, чем сами',
      'author': 'Анна Ахматова',
      'source': 'Записи из дневника',
      'image': 'assets/banner.jpg',
    },
    {
      'quote': 'Я не знаю, за что я люблю тебя —\nТы мне даже не нравишься...',
      'author': 'Марина Цветаева',
      'source': 'Стихотворение «Я не знаю, за что я люблю тебя»',
      'image': 'assets/banner.jpg',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Stack(
        children: [
          // PageView с фоном и градиентом
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: PageView.builder(
              controller: _pageController,
              itemCount: _slides.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Stack(
                  children: [
                    // Фоновое изображение
                    Positioned.fill(
                      child: Image.asset(
                        _slides[index]['image']!,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Градиент
                    Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.7),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                    // Цитата (в кавычках)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '«${_slides[index]['quote']}»', // ← кавычки добавлены
                            style: const TextStyle(
                              fontFamily: 'SofiaSansCondensed',
                              fontWeight: FontWeight.w700,
                              fontSize: 27,
                              color: Color(0xFFFEBC2F),
                              height: 1.1,
                            ),
                            textAlign: TextAlign.start,
                          ),
                        ],
                      ),
                    ),
                    // 
                    Positioned(
                      bottom: 26, 
                      left: 16,
                      right: 16,
                      child: Text(
                        '${_slides[index]['author']!}\n${_slides[index]['source']!}',
                        style: const TextStyle(
                          fontFamily: 'SofiaSansCondensed',
                          fontWeight: FontWeight.w400,
                          fontSize: 16, // уменьшил до 14 для баланса
                          color: Color(0xFFDAD5C6),
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // Индикаторы в самом низу
          Positioned(
            bottom: 8,
            left: 16,
            
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _slides.length,
                (index) => Container(
                  width: 6,
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentPage == index
                        ? const Color(0xFFFEBC2F)
                        : const Color(0xFFDAD5C6),
                  ),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}