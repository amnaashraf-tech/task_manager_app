import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/data/models/task_model.dart';

class TaskDetailsView extends StatelessWidget {
  const TaskDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final TaskModel task = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Task Details"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              task.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(task.description),

            const SizedBox(height: 20),

            Text(
              task.isCompleted
                  ? "Status : Completed"
                  : "Status : Pending",
            ),

            const SizedBox(height: 20),

            Text(
              task.dueDate == null
                  ? "Due Date : Not Selected"
                  : "Due Date : ${task.dueDate!.toDate().toString().split(' ').first}",
            ),
          ],
        ),
      ),
    );
  }
}