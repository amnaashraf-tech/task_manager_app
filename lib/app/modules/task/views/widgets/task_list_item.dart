import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/data/models/task_model.dart';
import 'package:task_manager/app/modules/task/controllers/task_controller.dart';

class TaskListItem extends GetView<TaskController> {
  const TaskListItem({
    super.key,
    required this.task,
  });

  final TaskModel task;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Checkbox(
          value: task.isCompleted,
          onChanged: (_) => controller.onTaskStatusChanged(task),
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
        onTap: () => controller.onTaskPressed(task),
        trailing: PopupMenuButton<String>(
          onSelected: (value) =>
              controller.onMenuSelected(value, task),
          itemBuilder: (context) => const [
            PopupMenuItem(
              value: 'edit',
              child: Text("Edit"),
            ),
            PopupMenuItem(
              value: 'delete',
              child: Text("Delete"),
            ),
          ],
        ),
      ),
    );
  }
}