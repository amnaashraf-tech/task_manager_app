import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/models/task_model.dart';
import '../modules/task/controllers/task_controller.dart';

class RecentTaskTile extends StatelessWidget {
  final TaskModel task;

  const RecentTaskTile({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaskController>();

    return Card(
      child: ListTile(
        leading: Icon(
          task.isCompleted
              ? Icons.check_circle
              : Icons.radio_button_unchecked,
          color: task.isCompleted
              ? Colors.green
              : Colors.grey,
        ),
        title: Text(task.title),
        subtitle: Text(task.description),
        trailing: PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert),
          onSelected: (value) {
            if (value == 'completed') {
              controller.markTaskAsCompleted(task);
            }
          },
          itemBuilder: (context) => const [
            PopupMenuItem(
              value: 'completed',
              child: Text("Completed"),
            ),
          ],
        ),
      ),
    );
  }
}