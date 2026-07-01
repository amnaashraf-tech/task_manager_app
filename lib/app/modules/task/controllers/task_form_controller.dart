import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/data/models/task_model.dart';
import 'package:task_manager/app/data/providers/firebase_provider.dart';
import 'package:task_manager/app/services/task_service.dart';


class TaskFormController extends GetxController {
  final TaskService _taskService = TaskService.instance;
  final FirebaseProvider _provider = FirebaseProvider.instance;

  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  final isLoading = false.obs;

  final selectedDueDate = Rxn<DateTime>();

  Future<void> addTask() async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      final doc = _provider.tasksCollection.doc();

      final task = TaskModel(
        id: doc.id,
        userId: _provider.currentUser!.uid,
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
        isCompleted: false,
        createdAt: Timestamp.now(),
        dueDate: selectedDueDate.value == null
            ? null
            : Timestamp.fromDate(selectedDueDate.value!),
      );

      await _taskService.addTask(task);

      clearFields();

      Get.back();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateTask(TaskModel task) async {
    if (!formKey.currentState!.validate()) return;

    try {
      isLoading.value = true;

      await _taskService.updateTask(
        task.copyWith(
          title: titleController.text.trim(),
          description: descriptionController.text.trim(),
          dueDate: selectedDueDate.value == null
              ? null
              : Timestamp.fromDate(selectedDueDate.value!),
        ),
      );

      Get.back();
    } finally {
      isLoading.value = false;
    }
  }

  void loadTask(TaskModel task) {
    titleController.text = task.title;
    descriptionController.text = task.description;

    if (task.dueDate != null) {
      selectedDueDate.value = task.dueDate!.toDate();
    }
  }

  void clearFields() {
    titleController.clear();
    descriptionController.clear();
    selectedDueDate.value = null;
  }

  Future<void> pickDueDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );

    if (picked != null) {
      selectedDueDate.value = picked;
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}