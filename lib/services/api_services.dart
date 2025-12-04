import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/writer2.dart';
import '../models/article2.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:8080/api';
  static String? _token;

  static Map<String, String> get headers {
    return {
      'Authorization': 'Bearer $_token',
      'Content-Type': 'application/json',
    };
  }

  // Установка токена (вызывается из auth_service)
  static void setToken(String token) {
    _token = token;
  }

  // Получение токена
  static String? getToken() {
    return _token;
  }

  // Очистка токена
  static void clearToken() {
    _token = null;
  }

  // Writers
  static Future<List<Writer>> fetchWriters({String? category, String? query}) async {
    // Заглушка
    if( category != null) {
      return [
        Writer(
          id: 101,
          name: "Осип Мандельштам",
          image: 'assets/osip.jpg',
          isFavorite: false,
        ),
        Writer(
          id: 102,
          name: "Борис Рыжий",
          image: 'assets/esenin.jpg',
          isFavorite: true,
        ),
        Writer(
          id: 1,
          name: 'Александр Пушкин',
          image: 'assets/pushkin.jpg',
          isFavorite: false,
        ),
        Writer(
          id: 2,
          name: 'Марина Цветаева',
          image: 'assets/tsvetaeva.jpg',
          isFavorite: true,
        ),
        Writer(
          id: 3,
          name: 'Дмитрий Менделеев',
          image: 'assets/mendeleev.jpg',
          isFavorite: true,
        ),
      ];
    } else {
      throw Exception("Failed to load writers");
    }

    /*
    var url = '$baseUrl/writers';
    var params = <String, String>{};

    if (category != null) params['category'] = category;
    if (query != null) params['q'] = query;

    if (params.isNotEmpty) {
      url += '?${Uri.encodeQueryComponent(params)}';
    }

    final response = await http.get(Uri.parse(url), headers: headers);

    if (response.statusCode == 200) {
      List<dynamic> body = json.decode(response.body);
      List<Writer> writers = body
          .map((dynamic item) => Writer.fromJson(item))
          .toList();
      return writers;
    } else {
      throw Exception("Failed to load writers: ${response.statusCode}");
    }
    */
  }

  static Future<WriterDetail> fetchWriterById(int id) async {
    // Заглушка
    // Пример: возвращаем фиксированные данные для конкретного ID
    if (id == 101) {
      return WriterDetail(
        id: 101,
        name: "Осип Мандельштам",
        lifespan: "14.01.1891 - 27.12.1938",
        country: "Российская Империя",
        occupation: "Поэт",
        image: "assets/osip.jpg",
        isFavorite: false,
        content: "текст\n#Заголовок\nтекст!описание\nтекст",
      );
    } else if (id == 102) {
      return WriterDetail(
        id: 102,
        name: "Борис Рыжий",
        lifespan: "01.01.1970 - 01.01.2000",
        country: "Россия",
        occupation: "Поэт",
        image: "assets/pushkin.jpg",
        isFavorite: false,
        content: "Другой текст\n#Заголовок\nещё текст",
      );
    }
    throw Exception("Writer not found");

    /*
    final response = await http.get(Uri.parse('$baseUrl/writers/$id'), headers: headers);

    if (response.statusCode == 200) {
      return WriterDetail.fromJson(json.decode(response.body));
    } else {
      throw Exception("Failed to load writer: ${response.statusCode}");
    }
     */
  }

  // Articles
  static Future<List<Article>> fetchArticles() async {
    return [
      Article(
        id: 201,
        title: "Как поэты относились к восстанию декабристов?",
        description: "Рассказываем о теме благородства и человеческой верности",
        image: 'assets/1.jpg',
        isFavorite: true,
      ),
      Article(
        id: 202,
        title: "Только детские книги читать, только детские думы лелеять",
        description: "История создания одного из самых чувственных стихотворений",
        image: 'assets/2.jpg',
        isFavorite: true,
      ),
      Article(
          id: 202,
          title: 'Поэзия как протест: от Пушкина до Бродского',
          description: 'Поэзия как протест: от Пушкина до Бродского',
          image: 'assets/1.jpg',
          isFavorite: false
      ),
    ];
    /*
    final response = await http.get(Uri.parse('$baseUrl/articles'), headers: headers);

    if (response.statusCode == 200) {
      List<dynamic> body = json.decode(response.body);
      List<Article> articles = body
          .map((dynamic item) => Article.fromJson(item))
          .toList();
      return articles;
    } else {
      throw Exception("Failed to load articles: ${response.statusCode}");
    }
     */
  }

  static Future<ArticleDetail> fetchArticleById(int id) async {
    if (id == 201) {
      return ArticleDetail(
        id: 201,
        title: "Как поэты относились к восстанию декабристов?",
        description: "Рассказываем о теме благородства и человеческой верности",
        image: "https://test/article201.png",
        isFavorite: true,
        content: "текст\n#Заголовок\nтекст!описание\nтекст",
      );
    } else if (id == 202) {
      return ArticleDetail(
        id: 202,
        title: "Только детские книги читать, только детские думы лелеять",
        description: "История создания одного из самых чувственных стихотворений",
        image: "https://test/article202.png",
        isFavorite: true,
        content: "другой текст\n#Заголовок\nещё текст",
      );
    }
    throw Exception("Article not found");
    /*
    final response = await http.get(Uri.parse('$baseUrl/articles/$id'), headers: headers);

    if (response.statusCode == 200) {
      return ArticleDetail.fromJson(json.decode(response.body));
    } else {
      throw Exception("Failed to load article: ${response.statusCode}");
    }
     */
  }

  // Обновление статуса "избранное" для писателя
  static Future<void> toggleWriterFavorite(int writerId, bool isFavorite) async {
    // Заглушка: просто имитируем успех
    // TODO: раскомментировать при подключении бэкенда
    /*
    final response = await http.post(
      Uri.parse('$baseUrl/writers/$writerId/favorite'),
      headers: headers,
      body: jsonEncode({'isFavorite': isFavorite}),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update writer favorite status');
    }
    */
  }

  // Обновление статуса "избранное" для статьи
  static Future<void> toggleArticleFavorite(int articleId, bool isFavorite) async {
    // Заглушка
    /*
    final response = await http.post(
      Uri.parse('$baseUrl/articles/$articleId/favorite'),
      headers: headers,
      body: jsonEncode({'isFavorite': isFavorite}),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update article favorite status');
    }
    */
  }
}