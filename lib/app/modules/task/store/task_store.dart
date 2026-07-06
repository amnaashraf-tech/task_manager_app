import 'package:get/get.dart';
import 'package:task_manager/app/data/models/task_model.dart';
import 'package:task_manager/app/services/task_service.dart';

class TaskStore {
  TaskStore();

  final TaskService taskService = TaskService.instance;

  final RxList<TaskModel> tasks = <TaskModel>[].obs;

  final RxBool isLoading = false.obs;
}