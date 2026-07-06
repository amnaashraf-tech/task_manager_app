import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/modules/authentication/controllers/authentication_controller.dart';

import 'package:task_manager/app/routes/app_pages.dart';
import 'package:task_manager/app/utils/validators.dart';

import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_field.dart';


class RegisterView extends GetView<AuthenticationController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Account"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: controller.registerFormKey,
            child: Column(
              children: [
                const SizedBox(height: 20),

                CustomTextField(
                  controller: controller.registerNameController,
                  hintText: "Enter Full Name",
                  labelText: "Full Name",
                  prefixIcon: Icons.person,
                  validator: Validators.validateName,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: controller.registerEmailController,
                  hintText: "Enter Email",
                  labelText: "Email",
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.email,
                  validator: Validators.validateEmail,
                ),

                const SizedBox(height: 20),

                Obx(
                  () => CustomTextField(
                    controller: controller.registerPasswordController,
                    hintText: "Enter Password",
                    labelText: "Password",
                    prefixIcon: Icons.lock,
                    obscureText: controller.obscurePassword.value,
                    suffixIcon: controller.obscurePassword.value
                        ? Icons.visibility
                        : Icons.visibility_off,
                    onSuffixTap: () {
                      controller.obscurePassword.toggle();
                    },
                    validator: Validators.validatePassword,
                  ),
                ),

                const SizedBox(height: 30),

                Obx(
                  () => CustomButton(
                    text: "Create Account",
                    isLoading: controller.isLoading.value,
                    onPressed: controller.register,
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account?"),
                    TextButton(
                      onPressed: () {
                        Get.offNamed(Routes.LOGIN);
                      },
                      child: const Text("Login"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}