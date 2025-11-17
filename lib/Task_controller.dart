import 'package:get/get.dart';
import 'package:todoapp_using_getx/task_model.dart';

class TodoController extends GetxController{
  var tasks=<Task>[].obs;

  void addTask(String title){
    tasks.add(Task(title: title));
  }

  void toggleTask(int index){
    tasks[index].isDone=!tasks[index].isDone;
    tasks.refresh();
  }
  void deleteTask(int index){
    tasks.removeAt(index);
  }
}