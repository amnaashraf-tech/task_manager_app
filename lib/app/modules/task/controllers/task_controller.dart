import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/data/models/task_model.dart';
import 'package:task_manager/app/modules/task/controllers/task_form_controller.dart';
import 'package:task_manager/app/modules/task/store/task_store.dart';
import 'package:task_manager/app/routes/app_pages.dart';

class TaskController extends GetxController {
  final TaskStore store = TaskStore();

  StreamSubscription? _taskSubscription;

  @override
  void onInit() {
    super.onInit();
    debugPrint('TaskController: $hashCode');
    getTasks();
  }
  final Rxn<TaskModel> selectedTask = Rxn<TaskModel>();

  RxList<TaskModel> get tasks => store.tasks;

  RxBool get isLoading => store.isLoading;
  void setSelectedTask(TaskModel task) {
  selectedTask.value = task;
}

 void getTasks() {
  _taskSubscription?.cancel();

  _taskSubscription = store.taskService.getTasks().listen(
    (snapshot) {
      debugPrint('Snapshot received: ${snapshot.docs.length}');

      final tasks = snapshot.docs
          .map((doc) => TaskModel.fromMap(doc.data()))
          .toList();

      debugPrint(tasks.map((e) => e.title).toList().toString());

      store.tasks.assignAll(tasks);
    },
    onError: (error) {
      debugPrint(error.toString());
    },
  );
}

  int get totalTasks => store.tasks.length;

  int get completedTasks =>
      store.tasks.where((task) => task.isCompleted).length;

  int get pendingTasks =>
      store.tasks.where((task) => !task.isCompleted).length;

  List<TaskModel> get recentTasks {
    final pending =
        store.tasks.where((task) => !task.isCompleted).toList();

    if (pending.length <= 5) {
      return pending;
    }

    return pending.take(5).toList();
  }

  Future<void> markTaskAsCompleted(TaskModel task) async {
    try {
      await store.taskService.updateTaskStatus(
        task.id,
        true,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      store.isLoading.value = true;

      await store.taskService.deleteTask(taskId);

      Get.snackbar(
        "Success",
        "Task deleted successfully",
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    } finally {
      store.isLoading.value = false;
    }
  }

  Future<void> toggleTaskStatus(TaskModel task) async {
    try {
      await store.taskService.updateTaskStatus(
        task.id,
        !task.isCompleted,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
      );
    }
  }

  Future<void> onTaskStatusChanged(TaskModel task) async {
    await toggleTaskStatus(task);
  }

  void onTaskPressed(TaskModel task) {
  selectedTask.value = task;

Get.toNamed(Routes.TASK_DETAILS);
  }

  void onAddTaskPressed() {
    final taskFormController = Get.find<TaskFormController>();

    taskFormController.clearFields();

    Get.toNamed(Routes.ADD_TASK);
  }

  void onMenuSelected(
    String value,
    TaskModel task,
  ) {
    final taskFormController = Get.find<TaskFormController>();

    switch (value) {
      case 'edit':
        taskFormController.loadTask(task);

       selectedTask.value = task;

Get.toNamed(
  Routes.EDIT_TASK,
);
        break;

      case 'delete':
        deleteTask(task.id);
        break;
    }
  }
 

  @override
  void onClose() {
    _taskSubscription?.cancel();
    super.onClose();
  }
}