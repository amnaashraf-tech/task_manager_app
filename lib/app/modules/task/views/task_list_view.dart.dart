import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/modules/task/controllers/task_controller.dart';
import 'package:task_manager/app/modules/task/views/widgets/task_empty_view.dart';
import 'package:task_manager/app/modules/task/views/widgets/task_list.dart';
import 'package:task_manager/app/theme/app_colors.dart';
import 'package:task_manager/app/theme/app_icons.dart';

class TaskListView extends GetView<TaskController> {
  const TaskListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Tasks"),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        onPressed: controller.onAddTaskPressed,
        child: const Icon(AppIcons.add),
      ),
    body: Obx(() {
  if (controller.tasks.isEmpty) {
    return const TaskEmptyView();
  }

  return const TaskList();
}),
    );
  }
}