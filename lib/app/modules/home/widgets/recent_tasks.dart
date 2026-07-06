import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../task/controllers/task_controller.dart';
import '../../../widgets/empty_state.dart';
import '../../../widgets/recent_task_tile.dart';

class RecentTasks extends GetView<TaskController> {
  const RecentTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.recentTasks.isEmpty) {
        return const EmptyState(
          message: "No Tasks Available",
        );
      }

      return Column(
        children: controller.recentTasks
            .map(
              (task) => RecentTaskTile(task: task),
            )
            .toList(),
      );
    });
  }
}