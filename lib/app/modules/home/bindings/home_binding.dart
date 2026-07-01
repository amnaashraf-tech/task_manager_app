import 'package:get/get.dart';

import '../../task/controllers/task_controller.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );

    if (!Get.isRegistered<TaskController>()) {
      Get.lazyPut<TaskController>(
        () => TaskController(),
        fenix: true,
      );
    }
  }
}