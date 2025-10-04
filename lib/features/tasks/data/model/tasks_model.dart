import 'package:flutter/material.dart';

class TaskModel {
  final int? id;
  final String title;
  final String? description;
  final String? startTime;
  final String? endTime;
  final String status;
  final int colorIndex;
  final String? createdAt;

  TaskModel({
    this.id,
    required this.title,
    this.description,
    this.startTime,
    this.endTime,
    required this.status,
    required this.colorIndex,
    this.createdAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()),
      title: json['title'] ?? '',
      description: json['description'],
      startTime: json['start_time'],
      endTime: json['end_time'],
      status: json['status'] ?? 'todo',
      colorIndex: json['color_index'] is int
          ? json['color_index']
          : int.tryParse(json['color_index'].toString()) ?? 0,
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'start_time': startTime,
      'end_time': endTime,
      'status': status,
      'color_index': colorIndex,
    };
  }

  static List<Color> getTaskColors(bool isDarkMode) {
    return isDarkMode
        ? [
            Colors.blueGrey,
            Colors.deepPurple,
            Colors.teal,
            Colors.indigo,
            Colors.brown,
            Colors.deepOrange,
            Colors.cyan,
            Colors.green,
          ]
        : [
            Colors.blue,
            Colors.purple,
            Colors.teal,
            Colors.indigo,
            Colors.orange,
            Colors.red,
            Colors.cyan,
            Colors.green,
          ];
  }
}
