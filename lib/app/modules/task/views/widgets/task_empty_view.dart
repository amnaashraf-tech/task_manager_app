import 'package:flutter/material.dart';

class TaskEmptyView extends StatelessWidget {
  const TaskEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "No Tasks Found",
      ),
    );
  }
}