import 'package:get/get.dart';
import 'package:rankup/modules/tasks/tasks_controller.dart';

class TasksBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TasksController>(TasksController.new);
  }
}
