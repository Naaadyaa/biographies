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
          image: 'assets/ruziy.jpg',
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
        content: "# Осип Мандельштам: голос поэта в эпоху страха\n\nОсип Эмильевич Мандельштам (1891–1938) — один из величайших русских поэтов Серебряного века, чьё творчество стало символом художественной свободы и мужественного сопротивления тоталитаризму.\n\n#Жизнь и творчество\n\nРодившийся в Варшаве в семье еврейского торговца, Мандельштам с ранних лет проявил тягу к литературе и философии. Он учился в Париже, Гейдельберге, а затем в Петербургском университете, где начал активно участвовать в литературной жизни. В 1913 году вышел его первый сборник стихов «Камень», положивший начало его признанию как одного из лидеров акмеистского движения — направления, противопоставлявшего символизму ясность формы, конкретность образов и внимание к земной реальности.\n\n## Поэзия и эпоха\n\nМандельштам не стремился к политической публицистике, но его стихи постоянно звучали как вызов эпохе. Особенно известна его «Сталинская эпиграмма» (1933), в которой он с беспрецедентной отвагой обличил культ личности вождя. Это стихотворение стало роковым: арест, ссылка, повторный арест и гибель поэта в транзитном лагере под Владивостоком в 1938 году.\n\nНесмотря на преследования, Мандельштам продолжал писать даже в изгнании. Его поздние стихи — пронзительные, обнажённые, полные трагического предчувствия — вошли в историю русской литературы как свидетельство силы духа и верности слову.\n\n## Наследие\n\nПосле смерти Мандельштама его творчество долгое время оставалось под запретом. Благодаря героическим усилиям его жены, Надежды Яковлевны, многие стихи и прозаические тексты были сохранены и позже опубликованы за рубежом, а в СССР — только в период «оттепели» и позже.\n\nСегодня Осип Мандельштам воспринимается не только как поэт, но и как моральный ориентир — пример того, как искусство может противостоять тирании, даже ценой собственной жизни.\n\n> «Из детских слёз и слюны \n> Я творю мою державу...» \n> — Осип Мандельштам",
      );
    } if (id == 102) {
      return WriterDetail(
        id: 102,
        name: "Борис Рыжий",
        lifespan: "28.10.1974 – 07.05.2001",
        country: "СССР / Россия",
        occupation: "Поэт, геолог",
        image: "assets/ruziy.jpg",
        isFavorite: false,
        content: "# Борис Рыжий: тихий гений поколения\n\nБорис Борисович Рыжий — один из самых ярких поэтов поколения 1990-х, чьи стихи сочетают лирическую пронзительность, иронию и глубокую человеческую боль.\n\n#Жизнь и творчество\n\nРодился в Свердловске (ныне Екатеринбург). Учился на геологическом факультете Уральского университета. Работал геологом, преподавал английский. Его стихи быстро получили признание — он лауреат премий «Антибукер» и «Северная Пальмира».\n\n## Трагедия\n\nВ 27 лет Борис Рыжий покончил с собой. Причины остаются загадкой, но в его последних стихах звучит отчаяние и чувство одиночества. Его книга «Когда я вернусь, будет дождь» переиздаётся до сих пор.\n\n> «Я не хочу умирать, но, кажется, / Мне это больше не под силу»",
      );
    } if (id == 103) {
      return WriterDetail(
        id: 103,
        name: "Александр Пушкин",
        lifespan: "06.06.1799 – 10.02.1837",
        country: "Российская империя",
        occupation: "Поэт, писатель, драматург",
        image: "assets/pushkin.jpg",
        isFavorite: false,
        content: "# Александр Пушкин: основатель новой русской литературы\n ![](assets/pushkin.jpg)\n\nПушкин — национальный поэт России, чьё творчество определило развитие русского языка и литературы на столетия вперёд.\n\n#Жизнь и творчество\n\nРодился в Москве в дворянской семье. Учился в Царскосельском лицее. Уже в юности прославился вольнолюбивыми стихами. За участие в литературных и политических кружках не раз подвергался опале и ссылке.\n\n## Наследие\n\nСоздал такие шедевры, как «Евгений Онегин», «Капитанская дочка», «Повести Белкина», «Медный всадник». Его язык стал эталоном литературного русского.\n\nПогиб на дуэли с Жоржем Дантесом в 37 лет.\n\n> «Я памятник себе воздвиг нерукотворный… / Он императорам и рабам доступен будет»",
      );
    } if (id == 104) {
      return WriterDetail(
        id: 104,
        name: "Марина Цветаева",
        lifespan: "08.10.1892 – 31.08.1941",
        country: "Российская империя / СССР / Франция",
        occupation: "Поэтесса, переводчица",
        image: "assets/tsvetaeva.jpg",
        isFavorite: false,
        content: "# Марина Цветаева: поэзия как стихия\n\nЦветаева — одна из величайших поэтесс XX века, чьё творчество отличается страстностью, музыкальностью и предельной искренностью.\n\n#Жизнь и изгнание\n\nРодилась в Москве в семье профессора и пианистки. С 16 лет публиковалась. После революции муж, Сергей Эфрон, эмигрировал, и она последовала за ним в 1922 году. Жила в Берлине, Праге, Париже.\n\n## Трагедия возвращения\n\nВ 1939 году вернулась в СССР. Муж и дочь были арестованы, сын — на фронте. Осталась одна, в нищете и забвении. Покончила с собой в Елабуге.\n\nЕё стихи — о любви, изгнании, одиночестве, поэтическом призвании.\n\n> «Имя твоё — птица в руке, / Имя твоё — льдинка на языке»",
      );
    } if (id == 105) {
      return WriterDetail(
        id: 105,
        name: "Дмитрий Менделеев",
        lifespan: "08.02.1834 – 02.02.1907",
        country: "Российская империя",
        occupation: "Химик, учёный-энциклопедист",
        image: "assets/mendeleev.jpg",
        isFavorite: false,
        content: "# Дмитрий Менделеев: гений русской науки\n\nМенделеев — выдающийся русский учёный, чьё имя навсегда вошло в историю науки благодаря открытию Периодического закона химических элементов.\n\n#Научное наследие\n\nРодился в Тобольске в семье директора гимназии. Окончил Главный педагогический институт в Санкт-Петербурге. В 1869 году сформулировал Периодический закон и создал первую версию Периодической таблицы, предсказав свойства ещё не открытых элементов.\n\n## Широта интересов\n\nЗанимался не только химией, но и физикой, метрологией, экономикой, воздухоплаванием. Участвовал в создании русского бездымного пороха, разрабатывал стандарты нефти, изобретал парящие аэростаты.\n\n> «Наука начинается тогда, когда начинают измерять»",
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
        image: 'assets/1.jpg',
        isFavorite: true,
        content: "# Как поэты относились к Восстанию декабристов?\nТема **декабристов**, офицеров, восставших против царской власти, цепляет душу каверзностью своего вопроса. Это проблема серьезного мировоззренческого выбора, отношения к нравственным, моральным устоям, благородству и человеческой верности. Эта тема высокой человеческой трагедии.\n> «Свобода — это не только право, но и долг»\n## Александр Пушкин\nОтношения Пушкина с членами тайных кружков обросли мифами еще до восстановления 1825 года. Сразу после окончания лицея поэт был принят в литературное общество «Арзамас», где общался с будущими заговорщиками. Их социальным идеям он, безусловно, сочувствовал, да и сам сблизился своими антинародническими эпиграммами и выхихожками, однако не готов был принять стремления к насильственной смене власти.\nСуществует почти анекдотический рассказ о том, что поэт, отбывавший ссылку в Михайловском, выехал в Петербург сразу после того, как узнал о смерти...",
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