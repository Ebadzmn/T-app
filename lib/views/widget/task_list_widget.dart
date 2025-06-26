import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_app/controller/task_controller.dart';
import 'package:task_app/models/tas_model.dart';

class taskListWidget extends StatelessWidget {
  const taskListWidget({
    super.key,
    required this.controller,
  });

  final TaskController controller;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Obx(() {
        final tasks = controller.TaskForSelectedDate;
        if (tasks.isEmpty) {
          return const Center(child: Text('No Task for this date'));
        }
        return ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            final task = tasks[index];
            return Obx(() => Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 4),
                  child: Card(
                    color: Colors.white,
                    elevation: 2,
                    // ⬅️ wrap EACH item with Obx
                    child: ListTile(
                      title: Text(
                        task.title,
                        style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w500)),
                      ),
                      subtitle: Text(
                        task.description,
                        style: GoogleFonts.inter(
                            textStyle: const TextStyle(
                                fontWeight: FontWeight.w400, fontSize: 12)),
                      ),
                      trailing: SizedBox(
                        width: 100,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              onPressed: () {
                                // task.status.value =
                                //     task.status.value == TaskStatus.complete
                                //         ? TaskStatus.pending
                                //         : TaskStatus.complete;
                                controller.toggleStatus(task);
                              },
                              icon: Icon(
                                task.status.value ==
                                        TaskStatus.complete // ✅ Use .value
                                    ? Icons.check_circle
                                    : Icons.radio_button_unchecked,
                                color: task.status.value == TaskStatus.complete
                                    ? Colors.green
                                    : Colors.grey,
                              ),
                            ),
                            IconButton(
                                onPressed: () {
                                  controller.deleteTask(task);
                                  // controller.taskList.removeAt(index);
                                  // controller.deleteTask(task.id!);
                                },
                                icon: const Icon(Icons.delete))
                          ],
                        ),
                      ),
                    ),
                  ),
                ));
          },
        );
      }),
    );
  }
}
