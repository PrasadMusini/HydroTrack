import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sipnudge_task/models/hydration_stats.dart';
import 'package:sipnudge_task/utils/color.dart';

class HydrationSourceCard extends StatelessWidget {
  final List<HydrationModel> stats;

  const HydrationSourceCard({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    final totalLiters = stats.fold<double>(
      0,
      (sum, item) => sum + item.consumedLiters,
    );
    final waterLiters = totalLiters * 0.8;
    final foodLiters = totalLiters * 0.2;

    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF68566B),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            spreadRadius: 0,
            offset: const Offset(3, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Hydration Source",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildCircularIndicator(totalLiters),
              const SizedBox(width: 24),
              Expanded(
                child: _buildLegend(waterLiters, foodLiters, totalLiters),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCircularIndicator(double totalLiters) {
    final double waterPercent = totalLiters > 0 ? 0.8 : 0.0;
    return SizedBox(
      // color: Colors.red,
      width: 140,
      height: 120,
      child: CustomPaint(
        painter: _HydrationPainter(waterPercent: waterPercent),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                (totalLiters > 0) ? "100%" : "0",
                // "${totalLiters.toStringAsFixed(1)}L",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                "Water Intake",
                style: TextStyle(color: Colors.white70, fontSize: 10),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLegend(
    double waterLiters,
    double foodLiters,
    double totalLiters,
  ) {
    final waterPercentage = totalLiters > 0
        ? (waterLiters / totalLiters * 100)
        : 0;
    final foodPercentage = totalLiters > 0
        ? (foodLiters / totalLiters * 100)
        : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _LegendItem(
          color: CustomColor.blueColor,
          gradientColors: [CustomColor.blueColor, CustomColor.darkblueColor],
          text: "Water (${waterPercentage.toStringAsFixed(0)}%)",
          liters: waterLiters,
        ),

        const SizedBox(height: 12),
        _LegendItem(
          color: CustomColor.greenColor,
          text: "Food (${foodPercentage.toStringAsFixed(0)}%)",
          liters: foodLiters,
        ),
      ],
    );
  }
}

class _HydrationPainter extends CustomPainter {
  final double waterPercent;

  _HydrationPainter({required this.waterPercent});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const strokeWidth = 8.0;
    const startAngle = -pi / 2;

    final rect = Rect.fromCircle(center: center, radius: radius - strokeWidth);

    final waterPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: startAngle,
        endAngle: startAngle + (2 * pi * waterPercent),
        colors: [
          CustomColor.blueColor,
          CustomColor.blueColor,
          CustomColor.darkblueColor,
          CustomColor.darkblueColor,
        ],
        stops: const [0.0, 0.3, 0.7, 1.0],
      ).createShader(rect);

    final foodPaint = Paint()
      ..color = CustomColor.greenColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, startAngle, 2 * pi * waterPercent, false, waterPaint);
    canvas.drawArc(
      rect,
      startAngle + 2 * pi * waterPercent,
      2 * pi * (1 - waterPercent),
      false,
      foodPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _HydrationPainter oldDelegate) {
    return oldDelegate.waterPercent != waterPercent;
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String text;
  final double liters;
  final List<Color>? gradientColors;

  const _LegendItem({
    required this.color,
    required this.text,
    required this.liters,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasGradient =
        gradientColors != null && gradientColors!.length > 1;

    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: hasGradient ? null : color,
            gradient: hasGradient
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: gradientColors!,
                  )
                : null,
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 13),
            ),
            Text(
              "${liters.toStringAsFixed(2)}L",
              style: const TextStyle(color: Colors.white70, fontSize: 11),
            ),
          ],
        ),
      ],
    );
  }
}
