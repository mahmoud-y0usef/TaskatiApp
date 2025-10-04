import 'package:flutter/material.dart';
import 'package:taskati/features/home/ui/widgets/home_app_bar.dart';
import 'package:taskati/features/home/ui/widgets/home_action.dart';
import 'package:taskati/features/home/ui/widgets/home_calender.dart';
import 'package:taskati/features/home/ui/widgets/home_tasks.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();

    final today = DateTime.now();
    selectedDate = DateTime(today.year, today.month, today.day);
  }

  void onDateSelected(DateTime date) {
    setState(() {
      selectedDate = date;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
          child: Column(
            children: [
              const HomeAppBar(),
              const SizedBox(height: 20),
              HomeAction(selectedDate: selectedDate),
              const SizedBox(height: 20),
              HomeCalender(
                selectedDate: selectedDate,
                onDateSelected: onDateSelected,
              ),
              const SizedBox(height: 20),
              Expanded(
                child: HomeTasks(selectedDate: selectedDate),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
