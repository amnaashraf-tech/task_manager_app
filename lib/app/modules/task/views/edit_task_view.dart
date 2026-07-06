import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/data/models/task_model.dart';
import 'package:task_manager/app/modules/task/controllers/task_controller.dart';
import 'package:task_manager/app/modules/task/controllers/task_form_controller.dart';
import 'package:task_manager/app/utils/validators.dart';
import 'package:task_manager/app/widgets/custom_button.dart';
import 'package:task_manager/app/widgets/custom_text_field.dart';

class EditTaskView extends GetView<TaskFormController> {
  const EditTaskView({super.key});

  @override
  Widget build(BuildContext context) {
    final task = Get.find<TaskController>()
    .selectedTask
    .value!;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Task"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              CustomTextField(
                controller: controller.titleController,
                hintText: "Task Title",
                labelText: "Title",
                validator: Validators.validateTaskTitle,
              ),

              const SizedBox(height: 20),

              CustomTextField(
                controller: controller.descriptionController,
                hintText: "Task Description",
                labelText: "Description",
                validator: Validators.validateTaskDescription,
              ),

              const SizedBox(height: 20),

              Obx(
                () => ListTile(
                  title: Text(
                    controller.selectedDueDate.value == null
                        ? "Select Due Date"
                        : controller.selectedDueDate.value!
                            .toString()
                            .split(' ')
                            .first,
                  ),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () => controller.pickDueDate(context),
                ),
              ),

              const SizedBox(height: 30),

              Obx(
                () => CustomButton(
                  text: "Update Task",
                  isLoading: controller.isLoading.value,
                  onPressed: () => controller.updateTask(task),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}