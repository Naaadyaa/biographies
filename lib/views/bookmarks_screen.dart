import 'package:biographies_app/viewmodels/home_view_model.dart';
import 'package:biographies_app/views/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/writer2.dart';
import '../models/article2.dart';
import '../widgets/person_card.dart';  // новый виджет
import '../widgets/article_card.dart';
import '../viewmodels/bookmarks_viewmodel.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<BookmarksViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Закладки'),
        titleTextStyle: const TextStyle(
          fontFamily: 'SofiaSansCondensed',
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Color(0xFFDAD5C6),
        ),
        backgroundColor: const Color(0xFF1E1E1E),
        foregroundColor: const Color(0xFFDAD5C6),
        centerTitle: false,
      ),
      body: Container(
        color: const Color(0xFF1E1E1E),
        padding: const EdgeInsets.all(16),
        child: Consumer<BookmarksViewModel>(
          builder: (context, model, child) {
            if (model.isLoading) {
              return const Center(child: CircularProgressIndicator(color: Color(0xFFFEBC2F)));
            }

            final writers = model.writers;
            final articles = model.articles;

            if (writers.isEmpty && articles.isEmpty) {
              return _buildEmptyState();
            }

            return ListView(
              children: [
                if (writers.isNotEmpty) ...[
                  const Text(
                    'Биографии',
                    style: TextStyle(
                      fontFamily: 'SofiaSansCondensed',
                      fontSize: 21,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFDAD5C6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 2,
                      mainAxisSpacing: 8,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: writers.length,
                    itemBuilder: (context, index) {
                      final writer = writers[index];
                      return WriterCard(
                        writer: writer,
                        onToggleFavorite: () => model.toggleWriterFavorite(writer.id),
                      );
                    },
                  ),
                  const SizedBox(height: 32),
                ],
                if (articles.isNotEmpty) ...[
                  const Text(
                    'Статьи',
                    style: TextStyle(
                      fontFamily: 'SofiaSansCondensed',
                      fontSize: 21,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFDAD5C6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 0,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.5,
                    ),
                    itemCount: articles.length,
                    itemBuilder: (context, index) {
                      final article = articles[index];
                      return ArticleCard(
                        article: article,
                        onToggleFavorite: () => model.toggleArticleFavorite(article.id),
                      );
                    },
                  ),
                ],
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        onTap: (index) {
          switch (index) {
            case 0:
              //Navigator.pushReplacementNamed(context, '/'); break;
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => ChangeNotifierProvider(
                    create: (context) => HomeViewModel()..loadData(),
                    child: const HomeScreen(),
                  ),
                ),
              );
              break;
            case 1: Navigator.pushReplacementNamed(context, '/search'); break;
            case 2: break;
            case 3: Navigator.pushReplacementNamed(context, '/settings'); break;
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFFEBC2F),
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Здесь ничего нет',
            style: TextStyle(
              fontFamily: 'SofiaSansCondensed',
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: const Color(0xFFFEBC2F),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Добавьте понравившийся материал в избранное,\nнажав на закладку, и он отобразится в этом окне',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'SofiaSansCondensed',
              fontSize: 18,
              color: const Color(0xFFDAD5C6),
            ),
          ),
        ],
      ),
    );
  }
}