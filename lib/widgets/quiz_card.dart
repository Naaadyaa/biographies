// lib/widgets/quiz_card.dart
import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';

class QuizCard extends StatefulWidget {
  final String question;
  final String answer;
  final String imageUrl;

  const QuizCard({
    super.key,
    required this.question,
    required this.answer,
    required this.imageUrl,
  });

  @override
  State<QuizCard> createState() => _QuizCardState();
}

class _QuizCardState extends State<QuizCard> {
  @override
  Widget build(BuildContext context) {
    return FlipCard(
      flipOnTouch: true,
      direction: FlipDirection.HORIZONTAL,
      front: _buildCardSide(
        context: context,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  widget.question,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'SofiaSansCondensed',
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFFEBC2F),
                    height: 1.3,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Нажмите, чтобы узнать ответ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'SofiaSansCondensed',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xFF888888),
              ),
            ),
          ],
        ),
      ),
      back: _buildCardSide(
        context: context,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              widget.answer,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'SofiaSansCondensed',
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: Color(0xFFDAD5C6),
                height: 1.4,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCardSide({
    required BuildContext context,
    required Widget child,
  }) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.black.withOpacity(0.7),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                widget.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[900],
                    child: const Center(child: Icon(Icons.image, color: Colors.grey)),
                  );
                },
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.5),
                    Colors.black.withOpacity(0.7),
                  ],
                ),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}