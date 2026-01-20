import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sipnudge_task/models/hydration_stats.dart';
import 'package:sipnudge_task/utils/color.dart';

class DrinkCompletionCard extends StatefulWidget {
  final List<HydrationModel> stats;

  const DrinkCompletionCard({super.key, required this.stats});

  @override
  State<DrinkCompletionCard> createState() => _DrinkCompletionCardState();
}

class _DrinkCompletionCardState extends State<DrinkCompletionCard> {
  int _selectedSegment = 0;

  @override
  void initState() {
    super.initState();
    print('state.stats: ${widget.stats}');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: CustomColor.periodSelectorBgColor,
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
          _buildHeader(),
          const SizedBox(height: 16),
          // SizedBox(height: 200, child: BarChart(_barChartData())),
          SizedBox(
            height: 200,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _selectedSegment == 0
                  ? BarChart(_barChartData())
                  : LineChart(_lineChartData()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Text(
          "Drink Completion",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        SizedBox(
          width: 70,
          child: CupertinoSlidingSegmentedControl<int>(
            groupValue: _selectedSegment,
            backgroundColor: Colors.white,
            thumbColor: CustomColor.primaryColor,
            padding: EdgeInsets.zero,
            children: {
              0: _SegmentIcon(
                icon: Icons.bar_chart,
                isSelected: _selectedSegment == 0,
              ),
              1: _SegmentIcon(
                icon: Icons.show_chart,
                isSelected: _selectedSegment == 1,
              ),
            },
            onValueChanged: (value) {
              if (value == null) return;
              setState(() {
                _selectedSegment = value;
              });
            },
          ),
        ),
      ],
    );
  }

  BarChartData _barChartData() {
    return BarChartData(
      maxY: 100,
      minY: 0,
      gridData: FlGridData(show: false),
      borderData: FlBorderData(show: false),
      barTouchData: BarTouchData(
        enabled: true,
        touchTooltipData: BarTouchTooltipData(
          tooltipBorder: BorderSide(color: CustomColor.primaryColor, width: 2),
          tooltipBorderRadius: BorderRadius.circular(100),
          tooltipPadding: const EdgeInsets.all(5),
          fitInsideHorizontally: true,
          fitInsideVertically: true,
          getTooltipItem: (group, groupIndex, rod, rodIndex) {
            return BarTooltipItem(
              "${rod.toY.toInt()}%",
              const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            );
          },
        ),
      ),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 20,
            reservedSize: 36,
            getTitlesWidget: (value, _) {
              return Text(
                "${value.toInt()}%",
                style: const TextStyle(color: Colors.white70, fontSize: 10),
              );
            },
          ),
        ),
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (value, _) {
              final index = value.toInt();
              if (index < widget.stats.length) {
                return Text(
                  "${widget.stats[index].date.day}",
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                );
              }
              return const Text("");
            },
          ),
        ),
      ),
      barGroups: _barGroups(),
    );
  }

  List<BarChartGroupData> _barGroups() {
    return List.generate(widget.stats.length, (index) {
      final consumedPercentage = (widget.stats[index].consumedLiters / 3 * 100)
          .clamp(0, 100)
          .toDouble();
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: consumedPercentage,
            width: 16,
            borderRadius: BorderRadius.circular(8),
            color: CustomColor.primaryColor,
            // color: index == widget.stats.length ~/ 2
            //     ? CustomColor.primaryColor
            //     : const Color(0xFF7B4B9E),
          ),
        ],
      );
    });
  }

  LineChartData _lineChartData() {
    return LineChartData(
      minY: 0,
      maxY: 100,
      gridData: FlGridData(show: false),
      borderData: FlBorderData(show: false),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 20,
            reservedSize: 36,
            getTitlesWidget: (value, _) {
              return Text(
                "${value.toInt()}%",
                style: const TextStyle(color: Colors.white70, fontSize: 10),
              );
            },
          ),
        ),
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (value, _) {
              final index = value.toInt();
              if (index < widget.stats.length) {
                return Text(
                  "${widget.stats[index].date.day}",
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                );
              }
              return const Text("");
            },
          ),
        ),
      ),
      lineBarsData: [
        LineChartBarData(
          spots: List.generate(widget.stats.length, (index) {
            final consumedPercentage =
                (widget.stats[index].consumedLiters / 3 * 100)
                    .clamp(0, 100)
                    .toDouble();
            return FlSpot(index.toDouble(), consumedPercentage);
          }),
          isCurved: true,
          barWidth: 3,
          dotData: FlDotData(show: false),
          color: CustomColor.primaryColor,
        ),
      ],
    );
  }
}

class _SegmentIcon extends StatelessWidget {
  final IconData icon;
  final bool isSelected;

  const _SegmentIcon({required this.icon, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: 20,
      color: isSelected ? CustomColor.whiteColor : CustomColor.greyColor,
    );
  }
}
