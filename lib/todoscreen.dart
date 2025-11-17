import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todoapp_using_getx/Task_controller.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final TodoController controller = Get.put(TodoController());
  TextEditingController Taskcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Getx Todo App"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: Taskcontroller,
                    decoration: InputDecoration(
                      hintText: "Enter Task",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    if (Taskcontroller.text.isNotEmpty) {
                      controller.addTask(Taskcontroller.text.trim());
                      Taskcontroller.clear();
                    }
                  },
                  child: Text("Add"),
                ),
              ],
            ),
          ),
          Expanded(
            child: Obx(
              () => ListView.builder(
                itemCount: controller.tasks.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Checkbox(
                      value: controller.tasks[index].isDone,
                      onChanged: (value) {
                        controller.toggleTask(index);
                      },
                    ),
                    title: Text(
                      controller.tasks[index].title,
                      style: TextStyle(
                        decoration: controller.tasks[index].isDone
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    trailing: IconButton(onPressed: (){
                      controller.deleteTask(index);
                    }, icon: Icon(Icons.delete)),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
