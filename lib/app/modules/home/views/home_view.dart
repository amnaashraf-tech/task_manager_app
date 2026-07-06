import 'package:flutter/material.dart';
import 'package:task_manager/app/routes/app_pages.dart';
import 'package:get/get.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_statistics.dart';
import '../widgets/quick_actions.dart';
import '../widgets/recent_tasks.dart';
import '../../../widgets/section_title.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: const Text("Task Manager"),
  centerTitle: true,
  actions: [
    IconButton(
      icon: const Icon(Icons.logout),
      onPressed: () {
        Get.toNamed(Routes.LOGOUT);
      },
    ),
  ],
),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              DashboardHeader(),

              SizedBox(height: 25),

              DashboardStatistics(),

              SizedBox(height: 30),

              SectionTitle(
                title: "Quick Actions",
              ),

              SizedBox(height: 10),

              QuickActions(),

              SizedBox(height: 30),

              SectionTitle(
                title: "Recent Tasks",
              ),

              SizedBox(height: 10),

              RecentTasks(),
            ],
          ),
        ),
      ),
    );
  }
}