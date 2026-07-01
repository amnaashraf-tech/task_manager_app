import 'package:get/get.dart';

import '../controllers/task_controller.dart';
import '../controllers/task_form_controller.dart';

class TaskBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<TaskController>()) {
      Get.put<TaskController>(TaskController(), permanent: true);
    }
    if (!Get.isRegistered<TaskFormController>()) {
      Get.put<TaskFormController>(TaskFormController(), permanent: true);
    }
  }
}