import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:taskati/core/utils/app_colors.dart';
import 'package:taskati/core/utils/app_images.dart';
import 'package:taskati/core/utils/app_strings.dart';
import 'package:taskati/core/utils/app_text_style.dart';
import 'package:taskati/core/models/model_task.dart';
import 'package:taskati/core/widgets/widgets.dart';
import 'package:taskati/core/providers/theme_provider.dart';
import 'package:taskati/features/tasks/logic/tasks_cubit.dart';
import 'package:taskati/features/tasks/logic/tasks_state.dart';
import 'package:taskati/features/tasks/data/model/tasks_model.dart' as api_task;

class HomeTasks extends StatefulWidget {
  final DateTime selectedDate;
  const HomeTasks({super.key, required this.selectedDate});
  @override
  State<HomeTasks> createState() => _HomeTasksState();
}

class _HomeTasksState extends State<HomeTasks> {
  @override
  void initState() {
    super.initState();
    // جلب المهام عند أول بناء
    Future.microtask(() {
      context.read<TasksCubit>().fetchTasks();
    });
  }

  List<api_task.TaskModel> _getTasksByStatus(List<api_task.TaskModel> tasks, String status) {
    // فلترة حسب الحالة والتاريخ المختار باستخدام createdAt
    return tasks.where((task) {
      if (task.status != status) return false;
      final createdAt = task.createdAt;
      if (createdAt == null) return false;
      try {
        // خذ فقط التاريخ بدون الوقت للمقارنة
        final createdDate = DateTime.parse(createdAt);
        return createdDate.year == widget.selectedDate.year &&
            createdDate.month == widget.selectedDate.month &&
            createdDate.day == widget.selectedDate.day;
      } catch (_) {
        return false;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TasksCubit, TasksState>(
      builder: (context, state) {
        if (state is TasksLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is TasksError) {
          return Center(
            child: Text(
              state.message,
              style: const TextStyle(color: Colors.red),
            ),
          );
        }
        if (state is TasksLoaded) {
          final tasks = state.tasks;
          if (tasks.isEmpty) {
            return Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(AppImages.reloadTask, width: 200, height: 200),
                  const SizedBox(height: 10),
                  Text(
                    AppStrings.noTask,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.fontStyle17White.copyWith(
                      color: AppColors.four,
                    ),
                  ),
                ],
              ),
            );
          }
          // عرض الأعمدة الثلاثة في صف واحد بعرض الشاشة، وكل عمود فيه ListView عمودي
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TODO Column
              Expanded(
                child: TaskColumn(
                  title: "TODO",
                  color: Colors.blue,
                  tasks: _getTasksByStatus(tasks, "todo"),
                ),
              ),
              const SizedBox(width: 4),
              // PROGRESS Column
              Expanded(
                child: TaskColumn(
                  title: "PROGRESS",
                  color: Colors.orange,
                  tasks: _getTasksByStatus(tasks, "progress"),
                ),
              ),
              const SizedBox(width: 4),
              // DONE Column
              Expanded(
                child: TaskColumn(
                  title: "DONE",
                  color: Colors.green,
                  tasks: _getTasksByStatus(tasks, "done"),
                ),
              ),
            ],
          );
        }
        // الحالة الافتراضية
        return const SizedBox.shrink();
      },
    );
  }
}

class TaskColumn extends StatelessWidget {
  final String title;
  final Color color;
  final List<api_task.TaskModel> tasks;

  const TaskColumn({
    super.key,
    required this.title,
    required this.color,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Column Header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "${tasks.length}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Tasks List Area
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(8),
              child: tasks.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inbox_outlined,
                            size: 48,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "No tasks",
                            style: TextStyle(
                              color: Colors.grey[500],
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: HomeTaskCard(
                            task: tasks[index],
                          ),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeTaskCard extends StatelessWidget {
  final api_task.TaskModel task;

  const HomeTaskCard({
    super.key,
    required this.task,
  });

  void _showTaskOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Show Details'),
                onTap: () {
                  Navigator.pop(ctx);
                  _showTaskDetails(context);
                },
              ),
              // const Divider(height: 0),
              ListTile(
                leading: const Icon(Icons.sync_alt),
                title: const Text('Change Status'),
                onTap: () {
                  Navigator.pop(ctx);
                  _showStatusChangeMenu(context);
                },
              ),
              // const Divider(height: 0),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text('Delete Task', style: TextStyle(color: Colors.red)),
                onTap: () async {
                  Navigator.pop(ctx);
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (dctx) => AlertDialog(
                      title: const Text('Confirm Deletion'),
                      content: const Text('Are you sure you want to delete this task?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(dctx, false),
                          child: const Text('cancel'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(dctx, true),
                          child: const Text('delete', style: TextStyle(color: Colors.red)),
                        ),
                      ],
                    ),
                  );
                  if (confirm == true) {
                    context.read<TasksCubit>().deleteTask(task.id!);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showTaskDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(task.title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if ((task.description ?? '').isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(task.description ?? ''),
              ),
            Row(
              children: [
                const Icon(Icons.schedule, size: 16),
                const SizedBox(width: 4),
                Text('${task.startTime ?? ''} - ${task.endTime ?? ''}'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.flag, size: 16),
                const SizedBox(width: 4),
                Text('status: ${_statusText(task.status)}'),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('close'),
          ),
        ],
      ),
    );
  }

  void _showStatusChangeMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _statusChangeTile(context, 'todo', Icons.radio_button_unchecked, Colors.blue),
              _statusChangeTile(context, 'progress', Icons.timelapse, Colors.orange),
              _statusChangeTile(context, 'done', Icons.check_circle, Colors.green),
            ],
          ),
        );
      },
    );
  }

  Widget _statusChangeTile(BuildContext context, String status, IconData icon, Color color) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(_statusText(status)),
      onTap: () {
        Navigator.pop(context);
        if (task.status != status) {
          context.read<TasksCubit>().updateTaskStatus(task.id!, status);
        }
      },
      trailing: task.status == status
          ? const Icon(Icons.check, color: Colors.green)
          : null,
    );
  }

  static String _statusText(String status) {
    switch (status) {
      case 'todo':
        return 'To Do';
      case 'progress':
        return 'In Progress';
      case 'done':
        return 'Done';
      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return GestureDetector(
          onTap: () => _showTaskOptions(context),
          child: CustomCard(
            padding: const EdgeInsets.all(12),
            backgroundColor: api_task.TaskModel.getTaskColors(themeProvider.isDarkMode)[task.colorIndex % api_task.TaskModel.getTaskColors(themeProvider.isDarkMode).length],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  task.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.schedule, size: 12, color: Colors.white70),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        "${task.startTime ?? ''} - ${task.endTime ?? ''}",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                if ((task.description ?? '').isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    task.description ?? '',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      height: 1.2,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
