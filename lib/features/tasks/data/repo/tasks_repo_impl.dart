import 'package:http/http.dart';
import 'package:taskati/core/api/api_service.dart';
import 'package:taskati/core/api/endpoints.dart';
import '../model/tasks_model.dart';
import 'tasks_repo.dart';

class TasksRepoImpl implements TasksRepo {
  final ApiService _apiService = ApiService();

  @override
  Future<List<TaskModel>> fetchTasks() async {
    final response = await _apiService.get(ApiConfig.tasksEndpoint);
    final List data = response['data'] ?? [];
    return data.map((json) => TaskModel.fromJson(json)).toList();
  }

  @override
  Future<TaskModel> addTask(TaskModel task) async {
    final response = await _apiService.post(
      ApiConfig.tasksEndpoint,
      task.toJson(),
    );
    return TaskModel.fromJson(response['data']);
  }

  @override
  Future<TaskModel> updateTaskStatus(int id, String status) async {
    final response = await _apiService.put(
      '${ApiConfig.tasksEndpoint}/$id',
      {'status': status},
    );
    return TaskModel.fromJson(response['data']);
  }

  @override
  Future<void> deleteTask(int id) async {
    await _apiService.delete('${ApiConfig.tasksEndpoint}/$id');
  }
}
