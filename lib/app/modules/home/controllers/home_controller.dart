import 'package:get/get.dart';

import '../../task/controllers/task_controller.dart';

class HomeController extends GetxController {
  final TaskController taskController = Get.find<TaskController>();
}