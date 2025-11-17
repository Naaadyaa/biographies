// lib/widgets/circular_progress_widget.dart
import 'package:flutter/material.dart';

class CircularProgressWidget extends StatefulWidget {
  final double progress; // от 0.0 до 1.0
  final double radius;
  final Color backgroundColor;
  final Color progressColor;
  final String label;
  final TextStyle? labelStyle;

  const CircularProgressWidget({
    super.key,
    required this.progress,
    this.radius = 60,
    this.backgroundColor = const Color(0xFF333333),
    this.progressColor = const Color(0xFFFEBC2F),
    this.label = '',
    this.labelStyle,
  });

  @override
  State<CircularProgressWidget> createState() => _CircularProgressWidgetState();
}

class _CircularProgressWidgetState extends State<CircularProgressWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: widget.progress).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(CircularProgressWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _animation = Tween<double>(begin: oldWidget.progress, end: widget.progress).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      );
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return CustomPaint(
          painter: _CirclePainter(
            progress: _animation.value,
            backgroundColor: widget.backgroundColor,
            progressColor: widget.progressColor,
          ),
          child: SizedBox(
            width: widget.radius * 2,
            height: widget.radius * 2,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${(_animation.value * 100).round()}%',
                    style: const TextStyle(
                      fontFamily: 'SofiaSansCondensed',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFFEBC2F),
                    ),
                  ),
                  if (widget.label.isNotEmpty)
                    Text(
                      widget.label,
                      style: widget.labelStyle ??
                          const TextStyle(
                            fontFamily: 'SofiaSansCondensed',
                            fontSize: 18,
                            color: Color(0xFFDAD5C6),
                          ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CirclePainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;

  _CirclePainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final strokeWidth = 8.0;

    // Фоновый круг
    final bgPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius - strokeWidth / 2, bgPaint);

    // Прогресс
    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final progressAngle = 2 * 3.14159 * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
      -3.14159 / 2, // начать с верха
      progressAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}