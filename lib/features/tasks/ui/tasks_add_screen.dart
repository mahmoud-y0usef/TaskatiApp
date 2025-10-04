import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskati/core/models/model_task.dart';
import 'package:taskati/core/widgets/widgets.dart';
import 'package:taskati/core/providers/theme_provider.dart';
import '../logic/tasks_cubit.dart';
import '../../tasks/data/model/tasks_model.dart' as api_task;

class TasksAddScreen extends StatefulWidget {
  const TasksAddScreen({super.key, this.task});

  final TaskModel? task;

  @override
  State<TasksAddScreen> createState() => _TasksAddScreenState();
}

class _TasksAddScreenState extends State<TasksAddScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _startTimeController;
  late TextEditingController _endTimeController;

  TaskStatus _selectedStatus = TaskStatus.todo;
  int _selectedColorIndex = 0;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _descriptionController = TextEditingController(
      text: widget.task?.description ?? '',
    );
    _startTimeController = TextEditingController(
      text: widget.task?.startTime ?? _formatTime(DateTime.now()),
    );
    _endTimeController = TextEditingController(
      text:
          widget.task?.endTime ??
          _formatTime(DateTime.now().add(const Duration(hours: 1))),
    );

    if (widget.task != null) {
      _selectedStatus = widget.task!.status;
      _selectedColorIndex = widget.task!.colorIndex;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _startTimeController.dispose();
    _endTimeController.dispose();
    super.dispose();
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  Future<void> _selectTime(TextEditingController controller) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      final String formattedTime = picked.format(context);
      controller.text = formattedTime;
    }
  }

  void _saveTask() {
    if (_formKey.currentState!.validate()) {
      final api_task.TaskModel newTask = api_task.TaskModel(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        startTime: _startTimeController.text,
        endTime: _endTimeController.text,
        status: _selectedStatus.name,
        colorIndex: _selectedColorIndex,
      );
      context.read<TasksCubit>().addTask(newTask);
      Navigator.pop(context); // أغلق الشاشة بعد الإضافة
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          appBar: CustomAppBar(
            title: widget.task == null ? 'Add New Task' : 'Edit Task',
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 24.0),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Task Title
                    CustomTextField(
                      label: 'Task Title',
                      hintText: 'Enter task title',
                      controller: _titleController,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter a task title';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    // Task Description
                    CustomTextField(
                      label: 'Description',
                      hintText: 'Enter task description (optional)',
                      controller: _descriptionController,
                      maxLines: 3,
                    ),
                    const SizedBox(height: 24),

                    // Time Selection
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            label: 'Start Time',
                            hintText: 'Start time',
                            controller: _startTimeController,
                            readOnly: true,
                            onTap: () => _selectTime(_startTimeController),
                            suffixIcon: Icons.access_time,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: CustomTextField(
                            label: 'End Time',
                            hintText: 'End time',
                            controller: _endTimeController,
                            readOnly: true,
                            onTap: () => _selectTime(_endTimeController),
                            suffixIcon: Icons.access_time,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Task Status
                    const SectionHeader(title: 'Task Status'),
                    _buildStatusSelection(),
                    const SizedBox(height: 24),

                    // Color Selection
                    const SectionHeader(title: 'Task Color'),
                    _buildColorSelection(),
                    const SizedBox(height: 40),

                    // Save Button
                    CustomButton(
                      text: widget.task == null ? 'Create Task' : 'Update Task',
                      onPressed: _saveTask,
                      width: double.infinity,
                      height: 56,
                      fontSize: 18,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusSelection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: TaskStatus.values.map((status) {
          final bool isSelected = _selectedStatus == status;
          Color statusColor;
          String statusText;

          switch (status) {
            case TaskStatus.todo:
              statusColor = Colors.blue;
              statusText = 'TODO';
              break;
            case TaskStatus.progress:
              statusColor = Colors.orange;
              statusText = 'PROGRESS';
              break;
            case TaskStatus.done:
              statusColor = Colors.green;
              statusText = 'DONE';
              break;
          }

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                onTap: () => setState(() => _selectedStatus = status),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? statusColor : Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected ? statusColor : Colors.grey[300]!,
                      width: 2,
                    ),
                  ),
                  child: Text(
                    statusText,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey[700],
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildColorSelection() {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        final taskColors = TaskModel.getTaskColors(themeProvider.isDarkMode);
        
        return SizedBox(
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: taskColors.length,
            itemBuilder: (context, index) {
              final bool isSelected = _selectedColorIndex == index;
              final Color taskColor = taskColors[index];
              
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedColorIndex = index),
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: taskColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? 
                               (themeProvider.isDarkMode ? Colors.white : Colors.black) : 
                               Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.white, size: 24)
                        : null,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
