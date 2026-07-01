import 'dart:async';
import 'package:get/get.dart';
import 'package:task_manager/app/data/models/task_model.dart';
import 'package:task_manager/app/services/task_service.dart';
class TaskController extends GetxController {
  final TaskService _taskService = TaskService.instance;


  final RxList<TaskModel> tasks = <TaskModel>[].obs;

  final RxBool isLoading = false.obs;

  StreamSubscription? _taskSubscription;

  @override
  void onInit() {
    super.onInit();
    getTasks();
  }



  void getTasks() {
    _taskSubscription?.cancel();

    _taskSubscription = _taskService.getTasks().listen(
      (snapshot) {
        tasks.assignAll(
          snapshot.docs.map(
            (doc) => TaskModel.fromMap(doc.data()),
          ),
        );
      },
      onError: (error) {
        Get.snackbar(
          "Error",
          error.toString(),
        );
      },
    );
  }



  int get totalTasks => tasks.length;

  int get completedTasks =>
      tasks.where((task) => task.isCompleted).length;

  int get pendingTasks =>
      tasks.where((task) => !task.isCompleted).length;

List<TaskModel> get recentTasks {
  final pending = tasks.where((task) => !task.isCompleted).toList();

  if (pending.length <= 5) {
    return pending;
  }

  return pending.take(5).toList();
}

Future<void> markTaskAsCompleted(TaskModel task) async {
  try {
    await _taskService.updateTaskStatus(task.id, true);
  } catch (e) {
    Get.snackbar("Error", e.toString());
  }
}



  Future<void> deleteTask(String taskId) async {
    try {
      isLoading.value = true;

      await _taskService.deleteTask(taskId);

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
      isLoading.value = false;
    }
  }



  Future<void> toggleTaskStatus(TaskModel task) async {
    try {
      await _taskService.updateTaskStatus(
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

  @override
  void onClose() {
    _taskSubscription?.cancel();
    super.onClose();
  }
}