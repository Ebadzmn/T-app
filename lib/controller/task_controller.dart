import 'package:get/get.dart';
import 'package:task_app/database/task_db.dart';
import 'package:task_app/models/tas_model.dart';

class TaskController extends GetxController {
  var selectedDate = DateTime.now().obs;
  var taskList = <TaskModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Load initial tasks from the database or any other source if needed
    loadTasks();
  }

  void loadTasks() async {
    // Load tasks from the database
    var tasks = await TaskDatabase().getTasks();
    taskList.assignAll(tasks);
  }

  Future<void> addTaskToDatabase(TaskModel task) async {
    final int id = await TaskDatabase().insertTask(task);
    // Assign the ID to the task if it was auto-generated
    task.id = id;
    taskList.add(task);
  }

  // void addTask(TaskModel taskmodel) {
  //   taskList.add(taskmodel);
  // }

  Future<void> deleteTask(TaskModel task) async {
    if (task.id != null) {
      await TaskDatabase().deleteTask(task.id!);
      taskList.removeWhere((t) => t.id == task.id);
    }
  }

  Future<void> toggleStatus(TaskModel task) async {
    task.status.value = task.status.value == TaskStatus.complete
        ? TaskStatus.pending
        : TaskStatus.complete;

    await TaskDatabase().updateTask(task);
    taskList.refresh(); // 🔁 Force UI update
  }

  List<TaskModel> get TaskForSelectedDate {
    return taskList
        .where((TaskModel) =>
            TaskModel.date.year == selectedDate.value.year &&
            TaskModel.date.month == selectedDate.value.month &&
            TaskModel.date.day == selectedDate.value.day)
        .toList();
  }

  void changeDate(DateTime date) {
    selectedDate.value = date;
  }

  // void updateTaskStatus(int index, TaskStatus newStatus) {
  //   var task = taskList[index];
  //   task.status = newStatus;
  //   taskList[index] = task;
  // }
}
