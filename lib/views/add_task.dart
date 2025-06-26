import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_app/controller/task_controller.dart';
import 'package:task_app/models/tas_model.dart';

class AddTask extends StatelessWidget {
  AddTask({super.key, required this.date});
  final DateTime date;
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TaskController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          const SizedBox(
            height: 10,
          ),
          TextField(
            controller: descriptionController,
            decoration: const InputDecoration(labelText: 'Description'),
          ),
          const SizedBox(
            height: 10,
          ),
          ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty &&
                    descriptionController.text.isNotEmpty) {
                  controller.addTaskToDatabase(TaskModel(
                      title: titleController.text,
                      description: descriptionController.text,
                      date: date));
                  Get.back();
                } else {
                  Get.snackbar('Error', 'All Fields required');
                }
              },
              child: const Text('Submit'))
        ],
      )),
    );
  }
}
