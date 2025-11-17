import 'package:flutter/foundation.dart';
import '../models/section.dart';
import '../models/person.dart';

class HomeViewModel with ChangeNotifier {
  List<Section> _sections = [];
  bool _isLoading = true;

  List<Section> get sections => _sections;
  bool get isLoading => _isLoading;

  HomeViewModel() {
    _loadData();
  }

  Future<void> _loadData() async {
    await Future.delayed(const Duration(milliseconds: 500));

    final persons = [
      Person(
        id: '1',
        name: 'Осип Мандельштам',
        profession: 'Поэт',
        shortBio: 'Русский поэт, прозаик, эссеист',
        imageUrl: 'assets/osip.jpg',
      ),
      Person(
        id: '2',
        name: 'Сергей Есенин',
        profession: 'Поэт',
        shortBio: 'Русский поэт, представитель имажинизма',
        imageUrl: 'assets/esenin.jpg',
      ),
      Person(
        id: '3',
        name: 'Борис Рыжий',
        profession: 'Поэт',
        shortBio: 'Русский поэт, прозаик',
        imageUrl: 'assets/ruziy.jpg',
      ),
      Person(
        id: '4',
        name: 'Александр Пушкин',
        profession: 'Поэт',
        shortBio: 'Русский поэт, драматург, прозаик',
        imageUrl: 'assets/pushkin.jpg',
      ),
    ];

    _sections = [
      Section(title: 'Новое название баннера!', persons: []),
      Section(title: 'Писатели', persons: persons),
      Section(title: 'Статьи', persons: []),
    ];

    _isLoading = false;
    notifyListeners();
  }
}