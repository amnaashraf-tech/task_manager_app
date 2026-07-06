import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/modules/authentication/controllers/authentication_controller.dart';
import 'package:task_manager/app/routes/app_pages.dart';
import 'package:task_manager/app/utils/validators.dart';
import 'package:task_manager/app/widgets/custom_button.dart';
import 'package:task_manager/app/widgets/custom_text_field.dart';





class LoginView extends GetView<AuthenticationController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login"),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: controller.loginFormKey,
            child: Column(
              children: [
                const SizedBox(height: 30),

                CustomTextField(
                  controller: controller.loginEmailController,
                  hintText: "Enter Email",
                  labelText: "Email",
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.email,
                  validator: Validators.validateEmail,
                ),

                const SizedBox(height: 20),

                Obx(
                  () => CustomTextField(
                    controller: controller.loginPasswordController,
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
                    text: "Login",
                    isLoading: controller.isLoading.value,
                    onPressed: controller.login,
                  ),
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Get.toNamed(Routes.FORGOT_PASSWORD);
                    },
                    child: const Text("Forgot Password?"),
                  ),
                ),

                const Spacer(),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account?"),
                    TextButton(
                      onPressed: () {
                        Get.toNamed(Routes.REGISTER);
                      },
                      child: const Text("Register"),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}