import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/writer2.dart';
import '../models/article2.dart';
import 'package:flutter/foundation.dart';

class ApiService {
  static const String baseUrl = 'http://87.120.107.112:6890/api';
  static String? _token;

  static Map<String, String> get headers {
    return {
      "Authorization": '$_token',
      //'Content-Type': 'application/json',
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

  // ================ АВТОРИЗАЦИЯ ================
  static Future<Map<String, String>> login(String email, String password) async {
    debugPrint('CODEEEEEE');

    //return "eyJhbGciOiJ";

    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    debugPrint('CODEEEEEE $response.statusCode');
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final String token = data['token'];
      final userData = data['user'];

      final String userName = userData['name'];
      final String userEmail = userData['email'];

      return {
        'userName': userName,
        'userEmail': userEmail,
        'token': token,
      };
    } else {
      final errorMsg = response.statusCode == 401
          ? 'Неверный email или пароль'
          : 'Ошибка входа';
      throw Exception(errorMsg);
    }
  }

  // ================ РЕГИСТРАЦИЯ ================
  static Future<String> register(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final String token = data['token'];
      return token;
    } else {
      // Популярные коды ошибок
      if (response.statusCode == 409 || response.statusCode == 400) {

        throw Exception('Пользователь с таким email уже существует');
      } else {
        print(response.body);
        throw Exception('Ошибка регистрации');
      }
    }
  }

  // Writers
  static Future<List<Writer>> fetchWriters({String? category, String? query}) async {
    final uri = Uri.parse('$baseUrl/writers');
    final response = await http.get(uri, headers: headers);
    if (response.statusCode == 200) {
      final dynamic data = json.decode(response.body);
      List<dynamic> writersJson;

      if (data is List) {
        // Нормальный случай: пришёл массив
        writersJson = data;
      } else if (data is Map) {
        // Пришёл один объект — оборачиваем в список
        writersJson = [data];
      } else {
        writersJson = [];
      }

      final List<Writer> writers = writersJson
          .map((item) => Writer.fromJson(item as Map<String, dynamic>))
          .toList();

      debugPrint('📥 GOOD $writers');
      return writers;
    } else {
      debugPrint('📥 FAIL');
      throw Exception("Failed to load writers: ${response.statusCode}");
    }
    // Заглушка
/*
    if( category != null) {
      return [
        Writer(
          id: 101,
          name: "Осирррррррп Мандельштам",
          image: "https://upload.wikimedia.org/wikipedia/commons/4/40/Mandelshtam17.jpg",
          isFavorite: false,
        ),
        Writer(
          id: 102,
          name: "Борис Рыжий",
          image: 'https://kulturologia.ru/files/u18476/koshka-2.jpg',
          isFavorite: true,
        ),
        Writer(
          id: 103,
          name: 'Александр Пушкин',
          image: 'assets/pushkin.jpg',
          isFavorite: false,
        ),
        Writer(
          id: 104,
          name: 'Марина Цветаева',
          image: 'assets/tsvetaeva.jpg',
          isFavorite: true,
        ),
        Writer(
          id: 105,
          name: 'Дмитрий Менделеев',
          image: 'assets/mendeleev.jpg',
           isFavorite: true,
        ),
      ];
    } else {
      throw Exception("Failed to load writers");
    }
*/
  }

  static Future<WriterDetail> fetchWriterById(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/writers/$id/bio'), headers: headers);
    if (response.statusCode == 200) {
      debugPrint('WRITER BY ID DATA GOoOoOD');
      return WriterDetail.fromJson(json.decode(response.body));
    } else {
      throw Exception("Failed to load writer: ${response.statusCode}");
    }
    // Заглушка
    // Пример: возвращаем фиксированные данные для конкретного ID
/*
    if (id == 101) {
      return WriterDetail(
          id: 101,
          name: "Иисус Христос",
          lifespan: "ок. 4 г. до н.э. – ок. 30-33 г. н.э.",
          country: "Римская провинция Иудея",
          occupation: "Религиозный лидер",
          image: "https://kulturologia.ru/files/u18476/koshka-2.jpg",
          //image: "https://upload.wikimedia.org/wikipedia/commons/thumb/0/0c/Sistine_Chapel_-_Healing_of_the_leper.jpg/800px-Sistine_Chapel_-_Healing_of_the_leper.jpg",
          isFavorite: false,
          content: "# Иисус Христос: основатель христианства\n\n![](https://upload.wikimedia.org/wikipedia/commons/thumb/0/0c/Sistine_Chapel_-_Healing_of_the_leper.jpg/800px-Sistine_Chapel_-_Healing_of_the_leper.jpg)\n\nЦентральная фигура христианства, чье учение о любви, милосердии и спасении стало основой одной из крупнейших мировых религий.\n\n# Жизнь и проповедь\n\nРодился в Вифлееме, проповедовал в Галилее и Иудее. Его учение, записанное учениками в Евангелиях, подчеркивало духовное обновление, прощение и царствие Божие.\n\n## Влияние\n\nХристианство, основанное на его жизни и воскресении, распространилось по всему миру, оказав решающее влияние на западную цивилизацию, искусство, этику и календарь.\n\n> «Возлюби ближнего твоего, как самого себя»."
      );
    } if (id == 102) {
      return WriterDetail(
          id: 102,
          name: "Альберт Эйнштейн",
          lifespan: "14.03.1879 – 18.04.1955",
          country: "Германия, Швейцария, США",
          occupation: "Физик-теоретик",
          image: "https://upload.wikimedia.org/wikipedia/commons/thumb/3/3e/Einstein_1921_by_F_Schmutzer_-_restoration.jpg/800px-Einstein_1921_by_F_Schmutzer_-_restoration.jpg",
          isFavorite: false,
          content: "# Альберт Эйнштейн: отец современной физики\n\n![](https://upload.wikimedia.org/wikipedia/commons/thumb/3/3e/Einstein_1921_by_F_Schmutzer_-_restoration.jpg/800px-Einstein_1921_by_F_Schmutzer_-_restoration.jpg)\n\nАвтор теории относительности, революционизировавшей понимание пространства, времени, гравитации и Вселенной.\n\n# Научные достижения\n\nВ 1905 году опубликовал четыре статьи, изменившие физику («Год чудес»), включая специальную теорию относительности и уравнение E=mc². В 1915 году сформулировал общую теорию относительности.\n\n## Наследие\n\nЛауреат Нобелевской премии по физике 1921 года. Его идеи легли в основу космологии, ядерной энергии и технологий, включая GPS.\n\n> «Воображение важнее знания. Знания ограничены, тогда как воображение охватывает целый мир»."
      );
    } if (id == 103) {
      return WriterDetail(
          id: 103,
          name: "Уильям Шекспир",
          lifespan: "26.04.1564 – 23.04.1616",
          country: "Англия",
          occupation: "Драматург, поэт",
          image: "https://upload.wikimedia.org/wikipedia/commons/thumb/a/a2/Shakespeare.jpg/800px-Shakespeare.jpg",
          isFavorite: false,
          content: "# Уильям Шекспир: великий бард\n\n![](https://upload.wikimedia.org/wikipedia/commons/thumb/a/a2/Shakespeare.jpg/800px-Shakespeare.jpg)\n\nВеличайший англоязычный писатель, чьи работы являются столпом мировой литературы и драматургии.\n\n# Творческий путь\n\nАктер и совладелец театра «Глобус» в Лондоне. Автор 38 пьес, 154 сонетов и нескольких поэм. Его творчество охватывает комедии, трагедии, исторические хроники.\n\n## Влияние на культуру\n\nЕго пьесы («Гамлет», «Ромео и Джульетта», «Король Лир») переведены на все основные языки и ставятся чаще всех других. Он обогатил английский язык тысячами слов и выражений.\n\n> «Быть или не быть, вот в чем вопрос»."
      );чехов Чехов
    } if (id == 104) {
      return WriterDetail(
          id: 104,
          name: "Леонардо да Винчи",
          lifespan: "15.04.1452 – 02.05.1519",
          country: "Италия (Флоренция, Милан)",
          occupation: "Художник, ученый, изобретатель",
          image: "https://upload.wikimedia.org/wikipedia/commons/thumb/c/cb/Leonardo_da_Vinci_-_presumed_self-portrait_-_WGA12798.jpg/800px-Leonardo_da_Vinci_-_presumed_self-portrait_-_WGA12798.jpg",
          isFavorite: false,
          content: "# Леонардо да Винчи: универсальный гений Ренессанса\n\n![](https://upload.wikimedia.org/wikipedia/commons/thumb/c/cb/Leonardo_da_Vinci_-_presumed_self-portrait_-_WGA12798.jpg/800px-Leonardo_da_Vinci_-_presumed_self-portrait_-_WGA12798.jpg)\n\nИдеал «uomo universale» — человека эпохи Возрождения, сочетавшего в себе искусство и науку.\n\n# Разносторонний талант\n\nАвтор величайших картин, таких как «Мона Лиза» и «Тайная вечеря». Ведя тысячи страниц заметок, изучал анатомию, полет птиц, гидравлику, проектировал летательные аппараты, танки и машины.\n\n## Наследие\n\nЕго художественная техника сфумато и научный метод наблюдения оказали огромное влияние на последующие поколения. Его изобретения опередили время на столетия.\n\n> «Простота — это высшая степень изощренности»."
      );
    } if (id == 105) {
      return WriterDetail(
          id: 105,
          name: "Наполеон Бонапарт",
          lifespan: "15.08.1769 – 05.05.1821",
          country: "Франция",
          occupation: "Полководец, император",
          image: "https://upload.wikimedia.org/wikipedia/commons/thumb/5/50/Jacques-Louis_David_-_The_Emperor_Napoleon_in_His_Study_at_the_Tuileries_-_Google_Art_Project.jpg/800px-Jacques-Louis_David_-_The_Emperor_Napoleon_in_His_Study_at_the_Tuileries_-_Google_Art_Project.jpg",
          isFavorite: false,
          content: "# Осип Мандельштам: голос поэта в эпоху страха\n\nОсип Эмильевич Мандельштам (1891–1938) — один из величайших русских поэтов Серебряного века, чьё творчество стало символом художественной свободы и мужественного сопротивления тоталитаризму.\n\n#Жизнь и творчество\n\nРодившийся в Варшаве в семье еврейского торговца, Мандельштам с ранних лет проявил тягу к литературе и философии. Он учился в Париже, Гейдельберге, а затем в Петербургском университете, где начал активно участвовать в литературной жизни. В 1913 году вышел его первый сборник стихов «Камень», положивший начало его признанию как одного из лидеров акмеистского движения — направления, противопоставлявшего символизму ясность формы, конкретность образов и внимание к земной реальности.\n\n## Поэзия и эпоха\n\nМандельштам не стремился к политической публицистике, но его стихи постоянно звучали как вызов эпохе. Особенно известна его «Сталинская эпиграмма» (1933), в которой он с беспрецедентной отвагой обличил культ личности вождя. Это стихотворение стало роковым: арест, ссылка, повторный арест и гибель поэта в транзитном лагере под Владивостоком в 1938 году.\n\nНесмотря на преследования, Мандельштам продолжал писать даже в изгнании. Его поздние стихи — пронзительные, обнажённые, полные трагического предчувствия — вошли в историю русской литературы как свидетельство силы духа и верности слову.\n\n## Наследие\n\nПосле смерти Мандельштама его творчество долгое время оставалось под запретом. Благодаря героическим усилиям его жены, Надежды Яковлевны, многие стихи и прозаические тексты были сохранены и позже опубликованы за рубежом, а в СССР — только в период «оттепели» и позже.\n\nСегодня Осип Мандельштам воспринимается не только как поэт, но и как моральный ориентир — пример того, как искусство может противостоять тирании, даже ценой собственной жизни.\n\n> «Из детских слёз и слюны \n> Я творю мою державу...» \n> — Осип Мандельштам"
      );
    }
    throw Exception("Writer not found");
 */
  }

  // Articles
  static Future<List<Article>> fetchArticles() async {
  /*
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

*/
    final response = await http.get(Uri.parse('$baseUrl/articles'), headers: headers);

    if (response.statusCode == 200) {
      final dynamic data = json.decode(response.body);
      List<dynamic> articleJson;

      if (data is List) {
        // Нормальный случай: пришёл массив
        articleJson = data;
      } else if (data is Map) {
        // Пришёл один объект — оборачиваем в список
        articleJson = [data];
      } else {
        articleJson = [];
      }

      final List<Article> articles = articleJson
          .map((item) => Article.fromJson(item as Map<String, dynamic>))
          .toList();

      debugPrint('📥 GOOD $articles');
      return articles;
    } else {
      throw Exception("Failed to load articles: ${response.statusCode}");
    }
  }

  static Future<ArticleDetail> fetchArticleById(int id) async {
/*
    if (id == 201) {
      return ArticleDetail(
        id: 201,
        title: "Как поэты относились к восстанию декабристов?",
        description: "Рассказываем о теме благородства и человеческой верности",
        image: 'assets/1.jpg',
        isFavorite: true,
        content: "# Как поэты относились к Восстанию декабристов?\nТема **декабристов**, офицеров, восставших против царской власти, цепляет душу каверзностью своего вопроса. Это проблема серьезного мировоззренческого выбора, отношения к нравственным, моральным устоям, благородству и человеческой верности. Эта тема высокой человеческой трагедии.\n> «Свобода — это не только право, но и долг»\n## Александр Пушкин\nОтношения Пушкина с членами тайных кружков обросли мифами еще до восстановления 1825 года. Сразу после окончания лицея поэт был принят в литературное общество «Арзамас», где общался с будущими заговорщиками. Их социальным идеям он, безусловно, сочувствовал, да и сам сблизился своими антинародническими эпиграммами и выхихожками, однако не готов был принять стремления к насильственной смене власти.\nСуществует почти анекдотический рассказ о том, что поэт, отбывавший ссылку в Михайловском, выехал в Петербург сразу после того, как узнал о смерти... # Как поэты относились к Восстанию декабристов?\nТема **декабристов**, офицеров, восставших против царской власти, цепляет душу каверзностью своего вопроса. Это проблема серьезного мировоззренческого выбора, отношения к нравственным, моральным устоям, благородству и человеческой верности. Эта тема высокой человеческой трагедии.\n> «Свобода — это не только право, но и долг»\n## Александр Пушкин\nОтношения Пушкина с членами тайных кружков обросли мифами еще до восстановления 1825 года. Сразу после окончания лицея поэт был принят в литературное общество «Арзамас», где общался с будущими заговорщиками. Их социальным идеям он, безусловно, сочувствовал, да и сам сблизился своими антинародническими эпиграммами и выхихожками, однако не готов был принять стремления к насильственной смене власти.\nСуществует почти анекдотический рассказ о том, что поэт, отбывавший ссылку в Михайловском, выехал в Петербург сразу после того, как узнал о смерти... # Как поэты относились к Восстанию декабристов?\nТема **декабристов**, офицеров, восставших против царской власти, цепляет душу каверзностью своего вопроса. Это проблема серьезного мировоззренческого выбора, отношения к нравственным, моральным устоям, благородству и человеческой верности. Эта тема высокой человеческой трагедии.\n> «Свобода — это не только право, но и долг»\n## Александр Пушкин\nОтношения Пушкина с членами тайных кружков обросли мифами еще до восстановления 1825 года. Сразу после окончания лицея поэт был принят в литературное общество «Арзамас», где общался с будущими заговорщиками. Их социальным идеям он, безусловно, сочувствовал, да и сам сблизился своими антинародническими эпиграммами и выхихожками, однако не готов был принять стремления к насильственной смене власти.\nСуществует почти анекдотический рассказ о том, что поэт, отбывавший ссылку в Михайловском, выехал в Петербург сразу после того, как узнал о смерти... # Как поэты относились к Восстанию декабристов?\nТема **декабристов**, офицеров, восставших против царской власти, цепляет душу каверзностью своего вопроса. Это проблема серьезного мировоззренческого выбора, отношения к нравственным, моральным устоям, благородству и человеческой верности. Эта тема высокой человеческой трагедии.\n> «Свобода — это не только право, но и долг»\n## Александр Пушкин\nОтношения Пушкина с членами тайных кружков обросли мифами еще до восстановления 1825 года. Сразу после окончания лицея поэт был принят в литературное общество «Арзамас», где общался с будущими заговорщиками. Их социальным идеям он, безусловно, сочувствовал, да и сам сблизился своими антинародническими эпиграммами и выхихожками, однако не готов был принять стремления к насильственной смене власти.\nСуществует почти анекдотический рассказ о том, что поэт, отбывавший ссылку в Михайловском, выехал в Петербург сразу после того, как узнал о смерти...",
      );
    } else if (id == 202) {
      return ArticleDetail(
        id: 202,
        title: "Только детские книги читать, только детские думы лелеять",
        description: "История создания одного из самых чувственных стихотворений",
        image: 'assets/1.jpg',
        isFavorite: true,
        content: "другой текст\n#Заголовок\nещё текст",
      );
    }
    throw Exception("Article not found");

     */

    final response = await http.get(Uri.parse('$baseUrl/articles/$id'), headers: headers);

    if (response.statusCode == 200) {
      debugPrint('ARTICLE BY ID DATA GOoOoOD');
      return ArticleDetail.fromJson(json.decode(response.body));
    } else {
      throw Exception("Failed to load article: ${response.statusCode}");
    }
  }

  static Future<Map<String, dynamic>> fetchSearch({String? category, String? query,}) async {
    if (category == 'all') category = null;
    if (query == null || query.isEmpty || query == 'all') query = null;

    debugPrint('🔍 fetchSearch CATEGORY: $category - QUERY: $query');

    try {
      final uri = Uri.parse('$baseUrl/search').replace(
        queryParameters: {
          if (query != null) 'q': query,
          if (category != null) 'tags': category,
        },
      );
      debugPrint('🌐 Запрос к API: $uri');

      // Получаем данные
      final response = await http.get(uri, headers: headers);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        debugPrint('📊 Данные ответа: $data');
        // Парсим статьи
        List<Article> articles = [];
        if (data['articles'] is List) {
          articles = (data['articles'] as List)
              .map((item) => Article.fromJson(item as Map<String, dynamic>))
              .toList();
        }
        // Парсим авторов
        List<Writer> writers = [];
        if (data['writers'] is List) {
          writers = (data['writers'] as List)
              .map((item) => Writer.fromJson(item as Map<String, dynamic>))
              .toList();
        }

        // Получаем счетчики
        Map<String, int> counts = {};
        if (data['counts'] is Map) {
          counts = {
            'articles': (data['counts']['articles'] as num?)?.toInt() ?? 0,
            'writers': (data['counts']['writers'] as num?)?.toInt() ?? 0,
          };
        }

        return {
          'articles': articles,
          'writers': writers,
          'counts': counts,
          'query': data['query'] ?? query,
          'tags': data['tags'],
          'success': true,
        };
      } else {
        debugPrint('❌ Ошибка поиска: ${response.statusCode}');
        debugPrint('Тело ошибки: ${response.body}');

        return {
          'articles': [],
          'writers': [],
          'counts': {'articles': 0, 'writers': 0},
          'query': query,
          'tags': null,
          'success': false,
          'error': 'Ошибка сервера: ${response.statusCode}',
        };
      }
    } catch (e) {
      debugPrint('💥 Исключение при поиске: $e');
      return {
        'articles': [],
        'writers': [],
        'counts': {'articles': 0, 'writers': 0},
        'query': query,
        'tags': null,
        'success': false,
        'error': 'Сетевая ошибка: $e',
      };
    }
  }


  // Обновление статуса "избранное" для писателя
  static Future<void> toggleWriterFavorite(int writerId, bool isFavorite) async {
    // Заглушка: просто имитируем успе
    debugPrint('ИЗБРАННОЕ $writerId $isFavorite');
    final response = await http.post(
      Uri.parse('$baseUrl/favorites/writers/$writerId/toggle'),
      headers: headers,
      body: jsonEncode({'is_favorite': isFavorite}),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update writer favorite status');
    }

  }

  // Обновление статуса "избранное" для статьи
  static Future<void> toggleArticleFavorite(int articleId, bool isFavorite) async {
    // Заглушка
    debugPrint('ИЗБРАННОЕ $articleId $isFavorite');
    final response = await http.post(
      Uri.parse('$baseUrl/favorites/articles/$articleId/toggle'),
      headers: headers,
      body: jsonEncode({'is_favorite': isFavorite}),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to update article favorite status');
    }
  }

  // Получение всего прогресса при входе
  static Future<Map<String, double>> fetchReadingProgress() async {
    final uri = Uri.parse('$baseUrl/user/reading-progress');
    final response = await http.get(
      Uri.parse('$baseUrl/user/reading-progress'),
      headers: headers,
    );
    debugPrint('🌐 Запрос к API: $uri');
    debugPrint('🌐 Запрос прогресса при авторизации $response.statusCode');
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      // Ожидается: { "writers": { "101": 0.8, "102": 1.0 }, "articles": { "201": 0.5 } }
      final Map<String, double> flat = {};
      if (data['writers'] != null) {
        (data['writers'] as Map).forEach((key, value) {
          flat['w_$key'] = (value as num).toDouble();
        });
      }
      if (data['articles'] != null) {
        (data['articles'] as Map).forEach((key, value) {
          flat['a_$key'] = (value as num).toDouble();
        });
      }
      return flat;
    } else {
      debugPrint('❌ Ошибка прогресса: ${response.statusCode}');
      debugPrint('Тело ошибки: ${response.body}');
      //Заглушка временная
      final Map<String, dynamic> data = { "writers": { "101": 0.2 }, "articles": { "202": 0.3 } };
      final Map<String, double> flat = {};
      if (data['writers'] != null) {
        (data['writers'] as Map).forEach((key, value) {
          flat['w_$key'] = (value as num).toDouble();
        });
      }
      if (data['articles'] != null) {
        (data['articles'] as Map).forEach((key, value) {
          flat['a_$key'] = (value as num).toDouble();
        });
      }
      return flat;
      throw Exception('Не удалось загрузить прогресс чтения');
    }
  }

// Отправка одного прогресса (при достижении 1.0 или выходе)
  static Future<void> updateReadingProgress(String type, int id, double progress) async {
    final body = jsonEncode({
      'type': type, // 'writer' или 'article'
      'id': id,
      'progress': progress,
    });
    final response = await http.post(
      Uri.parse('$baseUrl/user/reading-progress'),
      headers: headers,
      body: body,
    );
    if (response.statusCode != 200) {
      throw Exception('Не удалось обновить прогресс');
    }
  }

// Отправка всего прогресса при выходе
  static Future<void> syncAllReadingProgress(Map<String, double> progressMap) async {
    final writers = <String, double>{};
    final articles = <String, double>{};

    progressMap.forEach((key, value) {
      if (key.startsWith('w_')) {
        writers[key.substring(2)] = value;
      } else if (key.startsWith('a_')) {
        articles[key.substring(2)] = value;
      }
    });

    final body = jsonEncode({
      'writers': writers,
      'articles': articles,
    });

    final response = await http.post(
      Uri.parse('$baseUrl/user/reading-progress/bulk'),
      headers: headers,
      body: body,
    );
    if (response.statusCode != 200) {
      throw Exception('Не удалось синхронизировать прогресс');
    }
  }



  // Функция для получения тегов/категорий для поиска
  static Future<List<String>> fetchSearchTags() async {
    /*
    return
      [
          "анализ",
          "драма",
          "драматургия",
          "жанр",
          "история",
          "классика",
          "культура",
          "литература",
          "монго",
          "поэзия",
          "психология",
          "рассказ",
          "реализм",
          "роман",
          "романтизм",
          "сатира",
          "фантастика",
          "философия"
        ];*/
    try {
      final uri = Uri.parse('$baseUrl/search/tags');
      final response = await http.get(
        uri,
        headers: headers,
      );
      debugPrint('🌐 Запрос к API: $uri');
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> tags = data['tags'];
        return tags.cast<String>();
      } else {
        throw Exception('Failed to load search tags: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching search tags: $e');
      throw e;
    }
  }
}