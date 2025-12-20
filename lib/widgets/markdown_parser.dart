// lib/widgets/markdown_parser.dart
import 'package:flutter/material.dart';

class MarkdownParser extends StatelessWidget {
  final String content;


  const MarkdownParser({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    debugPrint('FIRST VIEW $content');
    String normalized = content.replaceAll('\\n', '\n');
    //normalized = "Осип Мандельштам: голос поэта в эпоху страха\n\nОсип Эмильевич Мандельштам (1891–1938) — один из величайших русских поэтов Серебряного века, чьё творчество стало символом художественной свободы и мужественного сопротивления тоталитаризму.\n\n#Жизнь и творчество\n\nРодившийся в Варшаве в семье еврейского торговца, Мандельштам с ранних лет проявил тягу к литературе и философии. Он учился в Париже, Гейдельберге, а затем в Петербургском университете, где начал активно участвовать в литературной жизни. В 1913 году вышел его первый сборник стихов «Камень»,";

    final lines = normalized.split('\n');
    final widgets = <Widget>[];
    debugPrint('$lines');
    if (lines.isEmpty) {
      print('Список пуст');
    }

    if (lines.isNotEmpty) {
      print('В списке есть элементы');
      for (final line in lines){
        debugPrint('$line');
      }
    }

    for (final line in lines) {
      final trimmed = line.trim();
      //debugPrint('$trimmed');
      if (trimmed.isEmpty) {
        // Пропускаем пустые строки
        continue;
      }else if (trimmed.startsWith('##')) {
        // Заголовок второго уровня: ##Подзаголовок
        final title = trimmed.substring(2).trim();
        widgets.add(Text(
          title,
          style: const TextStyle(
            fontFamily: 'SofiaSansCondensed',
            fontWeight: FontWeight.w700,
            fontSize: 22,
            // меньше, чем у h1
            height: 1.2,
            color: Color(0xFFFEBC2F),
          ),
        ));
        widgets.add(const SizedBox(height: 8));
      } else if (trimmed.startsWith('#')) {
        // Заголовок: #Заголовок
        final title = trimmed.substring(1).trim();
        widgets.add(Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'SofiaSansCondensed',
            fontWeight: FontWeight.w700,
            fontSize: 26,
            height: 1.0,
            color: Color(0xFFFEBC2F),
          ),
        ));
        widgets.add(const SizedBox(height: 8));
      } else if (trimmed.startsWith('>')) {
        // Цитата: >Текст цитаты
        final quote = trimmed.substring(1).trim();
        widgets.add(Container(
          padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 16),
          decoration: const BoxDecoration(
            border: Border(
              left: BorderSide(color: Color(0xFFFEBC2F), width: 2),
            ),
          ),
          child: Text(
            '$quote',
            style: const TextStyle(
              fontFamily: 'SofiaSansCondensed',
              fontWeight: FontWeight.w400,
              fontSize: 18,
              color: Color(0xFFDAD5C6),
              fontStyle: FontStyle.italic,
              height: 1,
            ),
          ),
        ));
        widgets.add(const SizedBox(height: 8));
      } /* else if (trimmed.startsWith('![](') && trimmed.endsWith(')')) {
        // Изображение: ![](url)
        final url = trimmed.substring(4, trimmed.length - 1).trim();
        if (url.isNotEmpty) {
          widgets.add(const SizedBox(height: 16));
          widgets.add(Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                url,
                fit: BoxFit.fitHeight,
                width: double.infinity,
                height: 200,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Center(child: CircularProgressIndicator(color: Color(0xFFFEBC2F))),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    width: double.infinity,
                    color: Colors.grey[800],
                    child: const Center(child: Icon(Icons.image, color: Colors.grey)),
                  );
                },
              ),
            ),
          ));
          widgets.add(const SizedBox(height: 16));
        }
      } */
      else if (trimmed.startsWith('![](') && trimmed.endsWith(')')) {
        // Изображение из assets: ![](assets/filename.jpg)
        final path = trimmed.substring(4, trimmed.length - 1).trim();
        if (path.isNotEmpty) {
          widgets.add(const SizedBox(height: 16));
          widgets.add(Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),

              child: Image.network(
                path,
                fit: BoxFit.fitHeight,
                width: double.infinity,
                height: 200,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    width: double.infinity,
                    color: Colors.grey[800],
                    child: const Center(child: Icon(Icons.image, color: Colors.grey)),
                  );
                },
              ),
            ),
          ));
          widgets.add(const SizedBox(height: 16));
        }
      } else {
        // Обычный абзац
        final plainText = line.replaceAll('!', ' ');
        widgets.add(Text(
          plainText,
          style: const TextStyle(
            fontFamily: 'SofiaSansCondensed',
            fontWeight: FontWeight.w400,
            fontSize: 18,
            color: Color(0xFFDAD5C6),
            height: 1.5,
          ),
        ));
        widgets.add(const SizedBox(height: 16));
      }
    }
    debugPrint('Конец Паресра');
    return /* SingleChildScrollView(
      child: */ Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: widgets,
      //),
    );
  }
}