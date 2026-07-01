import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/routes/app_pages.dart';

class SplashController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void onInit() {
    super.onInit();
    checkUser();
  }

Future<void> checkUser() async {
  await Future.delayed(
    const Duration(seconds: 2),
  );

  if (_auth.currentUser != null) {
    Get.offAllNamed(Routes.HOME);
  } else {
    Get.offAllNamed(Routes.LOGIN);
  }
}

}