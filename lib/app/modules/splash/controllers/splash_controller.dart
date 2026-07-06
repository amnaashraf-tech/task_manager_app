import 'package:get/get.dart';
import 'package:task_manager/app/modules/splash/store/splash_store.dart';
import 'package:task_manager/app/routes/app_pages.dart';

class SplashController extends GetxController {
  final SplashStore store = SplashStore();

  @override
  void onInit() {
    super.onInit();
    checkUser();
  }

  Future<void> checkUser() async {
    await Future.delayed(
      const Duration(seconds: 2),
    );

    if (store.auth.currentUser != null) {
      Get.offAllNamed(Routes.HOME);
    } else {
      Get.offAllNamed(Routes.LOGIN);
    }
  }
}