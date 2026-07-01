import 'package:cloud_firestore/cloud_firestore.dart';

import '../data/models/task_model.dart';
import '../data/repositories/task_repository.dart';

class TaskService {
  TaskService._();

  static final TaskService instance = TaskService._();

  final TaskRepository _repository = TaskRepository();

  Future<void> addTask(TaskModel task) {
    return _repository.addTask(task);
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getTasks() {
    return _repository.getTasks();
  }

  Future<void> updateTask(TaskModel task) {
    return _repository.updateTask(task);
  }

  Future<void> deleteTask(String id) {
    return _repository.deleteTask(id);
  }

  Future<void> updateTaskStatus(
    String id,
    bool status,
  ) {
    return _repository.updateTaskStatus(
      id,
      status,
    );
  }
}