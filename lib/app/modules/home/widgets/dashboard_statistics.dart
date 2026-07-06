import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/modules/task/controllers/task_controller.dart';
import 'package:task_manager/app/widgets/dashboard_card.dart';

class DashboardStatistics extends GetView<TaskController> {
  const DashboardStatistics({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          Row(
            children: [
              DashboardCard(
                title: "Total",
                value: controller.totalTasks.toString(),
                icon: Icons.task,
                color: Colors.blue,
              ),
              const SizedBox(width: 12),
              DashboardCard(
                title: "Completed",
                value: controller.completedTasks.toString(),
                icon: Icons.check_circle,
                color: Colors.green,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              DashboardCard(
                title: "Pending",
                value: controller.pendingTasks.toString(),
                icon: Icons.pending_actions,
                color: Colors.orange,
              ),
              const SizedBox(width: 12),
              DashboardCard(
                title: "Recent",
                value: controller.recentTasks.length.toString(),
                icon: Icons.history,
                color: Colors.purple,
              ),
            ],
          ),
        ],
      ),
    );
  }
}