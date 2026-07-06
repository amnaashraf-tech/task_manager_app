import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/modules/authentication/controllers/authentication_controller.dart';
import 'package:task_manager/app/widgets/custom_button.dart';

class LogoutView extends GetView<AuthenticationController> {
  const LogoutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Logout"),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.logout,
                size: 80,
                color: Colors.red,
              ),

              const SizedBox(height: 20),

              const Text(
                "Are you sure you want to logout?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                "You will need to login again to access your account.",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              Obx(
                () => CustomButton(
                  text: "Logout",
                  isLoading: controller.isLoading.value,
                  onPressed: controller.logout,
                ),
              ),

              const SizedBox(height: 15),

              OutlinedButton(
                onPressed: () {
                  Get.back();
                },
                child: const Text("Cancel"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}