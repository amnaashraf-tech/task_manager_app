import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/task_model.dart';
import '../providers/firebase_provider.dart';

class TaskRepository {
  final FirebaseProvider _provider = FirebaseProvider.instance;

  Future<void> addTask(TaskModel task) async {
    await _provider.tasksCollection
        .doc(task.id)
        .set(task.toMap());
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getTasks() {
    return _provider.tasksCollection
        .where(
          'userId',
          isEqualTo: _provider.currentUser!.uid,
        )
        .orderBy(
          'createdAt',
          descending: true,
        )
        .snapshots();
  }

  Future<void> updateTask(TaskModel task) async {
    await _provider.tasksCollection
        .doc(task.id)
        .update(task.toMap());
  }

  Future<void> deleteTask(String taskId) async {
    await _provider.tasksCollection
        .doc(taskId)
        .delete();
  }

  Future<void> updateTaskStatus(
    String taskId,
    bool status,
  ) async {
    await _provider.tasksCollection
        .doc(taskId)
        .update({
      'isCompleted': status,
    });
  }
}