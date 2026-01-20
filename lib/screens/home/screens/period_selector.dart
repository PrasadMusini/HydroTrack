import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sipnudge_task/data/hydration_repository.dart';
import 'package:sipnudge_task/utils/color.dart';

class PeriodSelector extends StatelessWidget {
  final Intervals selected;
  final DateTime rangeStart;
  final DateTime rangeEnd;
  final ValueChanged<Intervals> onChanged;

  const PeriodSelector({
    super.key,
    required this.selected,
    required this.rangeStart,
    required this.rangeEnd,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = const ["Weekly", "Monthly", "Yearly"];
    final intervals = const [
      Intervals.weekly,
      Intervals.monthly,
      Intervals.yearly,
    ];

    int selectedIndex = intervals.indexOf(selected);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: CustomColor.periodSelectorBgColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTabBar(tabs, intervals, selectedIndex),
          const SizedBox(height: 10),
          _buildDateRow(),
        ],
      ),
    );
  }

  Widget _buildTabBar(
    List<String> tabs,
    List<Intervals> intervals,
    int selectedIndex,
  ) {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: CustomColor.whiteColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = selected == intervals[index];
          return Expanded(
            child: GestureDetector(
              onTap: () {
                onChanged(intervals[index]);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected
                      ? CustomColor.primaryColor
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  tabs[index],
                  style: TextStyle(
                    color: isSelected
                        ? CustomColor.whiteColor
                        : CustomColor.blackColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  String _formatDateRange() {
    final formatter = DateFormat('MMM d');
    final startFormatted = formatter.format(rangeStart);

    if (rangeStart.year != rangeEnd.year) {
      final startFullDate = DateFormat('MMM d, yyyy').format(rangeStart);
      final endFullDate = DateFormat('MMM d, yyyy').format(rangeEnd);
      return '$startFullDate - $endFullDate';
    } else {
      final endFormatted = DateFormat('MMM d, yyyy').format(rangeEnd);
      return '$startFormatted - $endFormatted';
    }
  }

  Widget _buildDateRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.chevron_left, color: CustomColor.whiteColor),
        ),
        const Spacer(),
        Text(
          _formatDateRange(),
          style: const TextStyle(
            color: CustomColor.whiteColor,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const Spacer(),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.chevron_right, color: CustomColor.whiteColor),
        ),
      ],
    );
  }
}
