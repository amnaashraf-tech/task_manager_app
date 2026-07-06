import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/modules/task/controllers/task_controller.dart';
import 'package:task_manager/app/modules/task/views/widgets/task_list_item.dart';

class TaskList extends GetView<TaskController> {
  const TaskList({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.tasks.length,
        itemBuilder: (context, index) {
          final task = controller.tasks[index];

          return TaskListItem(
            task: task,
          );
        },
      ),
    );
  }
}