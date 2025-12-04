import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/home_view_model.dart';
import '../widgets/person_card.dart';
import '../widgets/article_card.dart';
import '../widgets/banner_card.dart';
import '../widgets/quiz_card.dart';
import '../viewmodels/bookmarks_viewmodel.dart';
import '../views/bookmarks_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 20,
        backgroundColor: Colors.transparent,
        elevation: 0,
        
      ),
      body: Consumer<HomeViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), 
            children: [
              // Баннер
              
              const BannerCard(),
              const SizedBox(height: 24),

              const Text(
                'Пользователи играют',
                style: TextStyle(
                  fontFamily: 'SofiaSansCondensed',
                  fontSize: 21,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFFDAD5C6),
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 200, // высота слайдера
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 6, 
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  itemBuilder: (context, index) {
                    final questions = [
                      'Кто сыграл главную роль в фильме «Назад в будущее»?',
                      'Как звали первого человека, побывавшего в космосе?',
                      'Какой художник написал «Мона Лизу»?',
                      'Какая песня считается гимном рок-музыки 70-х?',
                      'Кто автор романа «1984»?',
                      'Как называется самый известный фильм Стивена Спилберга про динозавров?',
                    ];
                    final answers = [
                      'Майкл Дж. Фокс',
                      'Юрий Гагарин',
                      'Леонардо да Винчи',
                      '«Bohemian Rhapsody» — Queen',
                      'Джордж Оруэлл',
                      '«Парк юрского периода»',
                    ];
                    

                    return Padding(
                      padding: EdgeInsets.only(right: index == 5 ? 16 : 12),
                      child: QuizCard(
                        question: questions[index],
                        answer: answers[index],
                        imageUrl: 'assets/quiz.jpg',
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              // === Пользователи интересуются (писатели) ===
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Пользователи интересуются',
                    style: TextStyle(
                      fontFamily: 'SofiaSansCondensed',
                      fontSize: 21,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFDAD5C6),
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 170,
                    child: Consumer<HomeViewModel>(
                      builder: (context, viewModel, child) {
                        if (viewModel.isLoading) {
                          return const Center(child: CircularProgressIndicator(color: Color(0xFFFEBC2F)));
                        }
                        if (viewModel.writers.isEmpty) {
                          return const Center(child: Text('Нет данных', style: TextStyle(color: Colors.grey)));
                        }
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: viewModel.writers.length,
                          itemBuilder: (context, index) {
                            final writer = viewModel.writers[index];
                            return WriterCard(
                              writer: writer,
                              onToggleFavorite: () {
                                // Обновляем локально (в будущем — через ViewModel + API)
                                writer.isFavorite = !writer.isFavorite;
                                viewModel.notifyListeners(); // важно для обновления UI
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // === Пользователи читают (статьи) ===
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Пользователи читают',
                    style: TextStyle(
                      fontFamily: 'SofiaSansCondensed',
                      fontSize: 21,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFDAD5C6),
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 160,
                    child: Consumer<HomeViewModel>(
                      builder: (context, viewModel, child) {
                        if (viewModel.isLoading) {
                          return const Center(child: CircularProgressIndicator(color: Color(0xFFFEBC2F)));
                        }
                        if (viewModel.articles.isEmpty) {
                          return const Center(child: Text('Нет данных', style: TextStyle(color: Colors.grey)));
                        }
                        return ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: viewModel.articles.length,
                          itemBuilder: (context, index) {
                            final article = viewModel.articles[index];
                            return ArticleCard(
                              article: article,
                              onToggleFavorite: () {
                                article.isFavorite = !article.isFavorite;
                                viewModel.notifyListeners();
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
      currentIndex: 0,
      onTap: (index) {
        switch (index) {
          case 0:
            
            break;
          case 1:
            Navigator.pushNamed(context, '/search');
            break;
          case 2:
            /*
            Navigator.pushNamed(context, '/bookmarks');
            break;*/
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => ChangeNotifierProvider(
                  create: (context) => BookmarksViewModel()..loadBookmarkedContent(),
                  child: const BookmarksScreen(),
                ),
              ),
            );
          case 3:
            Navigator.pushNamed(context, '/settings');
            break;
        }
      },
      type: BottomNavigationBarType.fixed, 
      selectedItemColor: Color(0xFFFEBC2F),
      unselectedItemColor: Color(0xFFDAD5C6),
      backgroundColor: Color(0xFF212121), 
      showSelectedLabels: false, 
      showUnselectedLabels: false, 
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Главная', 
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Поиск',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bookmark_border),
          label: 'Закладки',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings),
          label: 'Настройки',),
        ],
      ),
    );
  }
}