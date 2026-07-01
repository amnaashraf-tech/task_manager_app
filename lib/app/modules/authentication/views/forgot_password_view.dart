import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/modules/authentication/controllers/authentication_controller.dart';
import 'package:task_manager/app/utils/validators.dart';
import 'package:task_manager/app/widgets/custom_button.dart';
import 'package:task_manager/app/widgets/custom_text_field.dart';



class ForgotPasswordView extends GetView<AuthenticationController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forgot Password"),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: controller.forgotPasswordFormKey,
            child: Column(
              children: [
                const SizedBox(height: 30),

                CustomTextField(
                  controller: controller.forgotEmailController,
                  hintText: "Enter your email",
                  labelText: "Email",
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.email,
                 validator: Validators.validateEmail,
                ),

                const SizedBox(height: 30),

                Obx(
                  () => CustomButton(
                    text: "Send Reset Email",
                    isLoading: controller.isLoading.value,
                    onPressed: controller.forgotPassword,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}