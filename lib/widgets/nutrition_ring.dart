import 'dart:math' as math;
import 'package:flutter/material.dart';

class NutritionRing extends StatelessWidget {
  final String label;
  final double value;
  final double max;
  final String unit;
  final Widget icon;

  const NutritionRing({
    super.key,
    required this.label,
    required this.value,
    required this.max,
    required this.unit,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (value / max) * 100;
    final isSmallScreen = MediaQuery.of(context).size.width < 600;
    final size = isSmallScreen ? 80.0 : 96.0;
    final radius = isSmallScreen ? 34.0 : 40.0;
    final strokeWidth = isSmallScreen ? 6.0 : 8.0;
    final circumference = 2 * math.pi * radius;

    return Column(
      children: [
        SizedBox(
          width: size,
          height: size,
          child: Stack(
            children: [
              CustomPaint(
                size: Size(size, size),
                painter: _RingPainter(
                  percentage: percentage,
                  radius: radius,
                  strokeWidth: strokeWidth,
                  circumference: circumference,
                ),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    icon,
                    const SizedBox(height: 4),
                    Text(
                      '${percentage.round()}%',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 10 : 12,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF222222),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: isSmallScreen ? 10 : 12,
            color: Colors.grey.shade500,
          ),
          textAlign: TextAlign.center,
        ),
        Text(
          '${value.toInt()}$unit',
          style: TextStyle(
            fontSize: isSmallScreen ? 10 : 12,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF222222),
          ),
        ),
      ],
    );
  }
}

class _RingPainter extends CustomPainter {
  final double percentage;
  final double radius;
  final double strokeWidth;
  final double circumference;

  _RingPainter({
    required this.percentage,
    required this.radius,
    required this.strokeWidth,
    required this.circumference,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // Background circle
    final backgroundPaint = Paint()
      ..color = const Color(0xFFF3F4F6)
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress circle
    final progressPaint = Paint()
      ..color = const Color(0xFFA8E6A1)
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final sweepAngle = (percentage / 100) * 2 * math.pi;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

