import 'package:flutter/material.dart';
import 'package:taskati/core/theme/app_theme.dart';

enum TaskStatus { todo, progress, done }

class TaskModel {
  final String title;
  final String description;
  final String startTime;
  final String endTime;
  final TaskStatus status;
  final int colorIndex;

  static const List<Color> taskColor = [
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.red,
  ];

  TaskModel({
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    this.status = TaskStatus.todo,
    this.colorIndex = 0,
  });

  // Helper getter for backward compatibility
  bool get isCompleted => status == TaskStatus.done;

  // Get theme-aware task color
  static Color getTaskColor(int colorIndex, bool isDarkMode) {
    final colors = AppTheme.getTaskColors(isDarkMode);
    return colors[colorIndex % colors.length];
  }

  // Get theme-aware task colors list
  static List<Color> getTaskColors(bool isDarkMode) {
    return AppTheme.getTaskColors(isDarkMode);
  }

  TaskModel copyWith({
    String? title,
    String? description,
    String? startTime,
    String? endTime,
    TaskStatus? status,
    int? colorIndex,
  }) {
    return TaskModel(
      title: title ?? this.title,
      description: description ?? this.description,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      status: status ?? this.status,
      colorIndex: colorIndex ?? this.colorIndex,
    );
  }
}
