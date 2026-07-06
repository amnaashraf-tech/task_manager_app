import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/modules/authentication/store/authentication_store.dart';
import '../../../routes/app_pages.dart';

class AuthenticationController extends GetxController {
  final AuthenticationStore store = AuthenticationStore();

  final loginFormKey = GlobalKey<FormState>();
  final registerFormKey = GlobalKey<FormState>();
  final forgotPasswordFormKey = GlobalKey<FormState>();

  final loginEmailController = TextEditingController();
  final loginPasswordController = TextEditingController();

  final registerNameController = TextEditingController();
  final registerEmailController = TextEditingController();
  final registerPasswordController = TextEditingController();

  final forgotEmailController = TextEditingController();
  RxBool get isLoading => store.isLoading;

  RxBool get obscurePassword => store.obscurePassword;

  Future<void> register() async {
    if (!registerFormKey.currentState!.validate()) return;

    try {
      store.isLoading.value = true;

      await store.authService.register(
        name: registerNameController.text.trim(),
        email: registerEmailController.text.trim(),
        password: registerPasswordController.text.trim(),
      );

      Get.snackbar(
        "Success",
        "Account created successfully",
        snackPosition: SnackPosition.BOTTOM,
      );

      Get.offAllNamed(Routes.HOME);
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      store.isLoading.value = false;
    }
  }

  Future<void> login() async {
    if (!loginFormKey.currentState!.validate()) return;

    try {
      store.isLoading.value = true;

      await store.authService.login(
        email: loginEmailController.text.trim(),
        password: loginPasswordController.text.trim(),
      );

      Get.offAllNamed(Routes.HOME);
    } catch (e) {
      Get.snackbar(
        "Login Failed",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      store.isLoading.value = false;
    }
  }

  Future<void> forgotPassword() async {
    if (!forgotPasswordFormKey.currentState!.validate()) return;

    try {
      store.isLoading.value = true;

      await store.authService.forgotPassword(forgotEmailController.text.trim());

      Get.snackbar(
        "Success",
        "Password reset email sent.",
        snackPosition: SnackPosition.BOTTOM,
      );

      Get.back();
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      store.isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      store.isLoading.value = true;

      await store.authService.logout();

      Get.offAllNamed(Routes.LOGIN);

      Get.snackbar(
        "Success",
        "Logged out successfully",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      store.isLoading.value = false;
    }
  }

  @override
  void onClose() {
    loginEmailController.dispose();
    loginPasswordController.dispose();

    registerNameController.dispose();
    registerEmailController.dispose();
    registerPasswordController.dispose();

    forgotEmailController.dispose();

    super.onClose();
  }
}
