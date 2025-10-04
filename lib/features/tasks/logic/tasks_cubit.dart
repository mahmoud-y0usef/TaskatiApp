import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/model/tasks_model.dart';
import '../data/repo/tasks_repo.dart';
import 'tasks_state.dart';

class TasksCubit extends Cubit<TasksState> {
  final TasksRepo tasksRepo;

  TasksCubit(this.tasksRepo) : super(TasksInitial());

  Future<void> fetchTasks() async {
    emit(TasksLoading());
    try {
      final tasks = await tasksRepo.fetchTasks();
      emit(TasksLoaded(tasks));
    } catch (e) {
      emit(TasksError(e.toString()));
    }
  }

  Future<void> addTask(TaskModel task) async {
    emit(TasksLoading());
    try {
      await tasksRepo.addTask(task);
      await fetchTasks();
    } catch (e) {
      emit(TasksError(e.toString()));
    }
  }

  Future<void> updateTaskStatus(int id, String status) async {
    emit(TasksLoading());
    try {
      await tasksRepo.updateTaskStatus(id, status);
      await fetchTasks();
    } catch (e) {
      emit(TasksError(e.toString()));
    }
  }

  Future<void> deleteTask(int id) async {
    emit(TasksLoading());
    try {
      await tasksRepo.deleteTask(id);
      await fetchTasks();
    } catch (e) {
      emit(TasksError(e.toString()));
    }
  }
}
