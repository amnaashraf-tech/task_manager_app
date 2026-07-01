import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              Get.toNamed(Routes.ADD_TASK);
            },
            icon: const Icon(Icons.add),
            label: const Text("Add Task"),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              Get.toNamed(Routes.TASK_LIST);
            },
            icon: const Icon(Icons.list),
            label: const Text("View Tasks"),
          ),
        ),
      ],
    );
  }
}