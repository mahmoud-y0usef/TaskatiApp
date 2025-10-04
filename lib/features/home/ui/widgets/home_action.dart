import 'package:flutter/material.dart';
import 'package:taskati/core/utils/app_colors.dart';
import 'package:taskati/core/utils/app_strings.dart';
import 'package:taskati/core/utils/app_text_style.dart';
import 'package:taskati/features/tasks/ui/tasks_add_screen.dart';
import 'package:taskati/core/widgets/widgets.dart';
import 'package:intl/intl.dart';

class HomeAction extends StatelessWidget {
  final DateTime selectedDate;
  const HomeAction({super.key, required this.selectedDate});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isToday = selectedDate.year == now.year &&
        selectedDate.month == now.month &&
        selectedDate.day == now.day;
    final formattedDate = isToday
        ? 'Today'
        : DateFormat.yMMMMd().format(selectedDate);

    return Row(
      children: [
        Expanded(
          child: Text(
            formattedDate,
            style: AppTextStyle.fontStyle20Bold,
          ),
        ),
        CustomButton(
          text: AppStrings.addTask,
          icon: Icons.add,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const TasksAddScreen()),
            );
          },
          fontSize: 17,
          fontWeight: FontWeight.normal,
          textColor: AppColors.second,
          padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
        ),
      ],
    );
  }
}
