import '../model/tasks_model.dart';

abstract class TasksRepo {
  Future<List<TaskModel>> fetchTasks();
  Future<TaskModel> addTask(TaskModel task);
  Future<TaskModel> updateTaskStatus(int id, String status);
  Future<void> deleteTask(int id);
}
