import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/modules/task/controllers/task_controller.dart';
import 'package:task_manager/app/modules/task/controllers/task_form_controller.dart';
import 'package:task_manager/app/routes/app_pages.dart';
import 'package:task_manager/app/theme/app_colors.dart';
import 'package:task_manager/app/theme/app_icons.dart';

class TaskListView extends GetView<TaskController> {
  const TaskListView({super.key});

  @override
  Widget build(BuildContext context) {
    final taskFormController = Get.find<TaskFormController>();
    return Scaffold(
      appBar: AppBar(title: const Text("My Tasks")),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        onPressed: () {
          taskFormController.clearFields();
          Get.toNamed(Routes.ADD_TASK);
        },
        child: const Icon(AppIcons.add),
      ),
      body: Obx(() {
        if (controller.tasks.isEmpty) {
          return const Center(child: Text("No Tasks Found"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.tasks.length,
          itemBuilder: (context, index) {
            final task = controller.tasks[index];

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: Checkbox(
                  value: task.isCompleted,
                  onChanged: (_) {
                    controller.toggleTaskStatus(task);
                  },
                ),
                title: Text(
                  task.title,
                  style: TextStyle(
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                subtitle: Text(task.description),
                onTap: () {
                  Get.toNamed(Routes.TASK_DETAILS, arguments: task);
                },
                trailing: PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'edit') {
                      taskFormController.loadTask(task);

                      Get.toNamed(Routes.EDIT_TASK, arguments: task);
                    }

                    if (value == 'delete') {
                      controller.deleteTask(task.id);
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'edit', child: Text("Edit")),
                    PopupMenuItem(value: 'delete', child: Text("Delete")),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
