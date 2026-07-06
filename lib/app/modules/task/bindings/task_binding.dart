import 'package:get/get.dart';
import 'package:task_manager/app/data/models/task_model.dart';

import '../controllers/task_controller.dart';
import '../controllers/task_form_controller.dart';

class TaskBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<TaskController>()) {
      Get.put(TaskController(), permanent: true);
    }

    if (!Get.isRegistered<TaskFormController>()) {
      Get.lazyPut(
        () => TaskFormController(),
      );
    }
  }
}