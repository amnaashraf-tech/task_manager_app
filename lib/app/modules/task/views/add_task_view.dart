import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/modules/task/controllers/task_form_controller.dart';

import '../../../utils/validators.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_text_field.dart';


class AddTaskView extends GetView<TaskFormController>{
  const AddTaskView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Task"),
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
                  text: "Add Task",
                  isLoading: controller.isLoading.value,
                  onPressed: controller.addTask,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}