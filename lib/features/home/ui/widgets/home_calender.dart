import 'package:flutter/material.dart';
import 'package:taskati/core/utils/app_colors.dart';
import 'package:taskati/core/utils/app_text_style.dart';
import 'package:intl/intl.dart';

class HomeCalender extends StatelessWidget {
  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;

  const HomeCalender({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    // 4 أيام: اليوم الحالي و3 أيام بعده
    final today = DateTime.now();
    final days = List.generate(4, (i) => DateTime(today.year, today.month, today.day + i));

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: days.map((date) {
        final isActive = _isSameDay(date, selectedDate);
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: GestureDetector(
              onTap: () => onDateSelected(date),
              child: DayContainer(
                date: date,
                isActive: isActive,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}

class DayContainer extends StatelessWidget {
  final DateTime date;
  final bool isActive;
  const DayContainer({super.key, required this.date, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    final month = DateFormat.MMM().format(date);
    final day = date.day.toString();
    final weekday = DateFormat.E().format(date).toUpperCase();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: isActive ? AppColors.first : AppColors.second,
        borderRadius: BorderRadius.circular(14),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: AppColors.first.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
        border: isActive
            ? Border.all(color: AppColors.first, width: 2)
            : Border.all(color: Colors.transparent),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            month,
            style: AppTextStyle.fontStyle17White.copyWith(
              color: isActive ? AppColors.second : AppColors.four,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            day,
            style: AppTextStyle.fontStyle17White.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: isActive ? AppColors.second : AppColors.four,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            weekday,
            style: AppTextStyle.fontStyle17White.copyWith(
              color: isActive ? AppColors.second : AppColors.four,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
