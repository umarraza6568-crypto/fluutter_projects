import 'package:flutter/material.dart';
import '../controller/todo_controller.dart';
import '../model/todo_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TodoController controller = TodoController();

  final TextEditingController titleController = TextEditingController();

  TodoPriority priority = TodoPriority.low;

  int id = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo App"),
      ),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(12),

            child: TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Enter Task",
                border: OutlineInputBorder(),
              ),
            ),
          ),

          ElevatedButton(
            onPressed: () {

              if(titleController.text.isEmpty) return;

              controller.addTodo(
                Todo(
                  id: id++,
                  title: titleController.text,
                  priority: priority,
                ),
              );

              titleController.clear();

              setState(() {});
            },

            child: const Text("Add Task"),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: controller.todos.length,

              itemBuilder: (context,index){

                Todo todo = controller.todos[index];

                return ListTile(

                  leading: Checkbox(

                    value: todo.completed,

                    onChanged: (value){

                      setState(() {

                        controller.toggleComplete(index);

                      });

                    },

                  ),

                  title: Text(
                    todo.title,
                    style: TextStyle(
                      decoration: todo.completed
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),

                  subtitle: Text(todo.priority.name),

                  trailing: IconButton(
                    icon: const Icon(Icons.delete,color: Colors.red),

                    onPressed: (){

                      setState(() {

                        controller.deleteTodo(index);

                      });

                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}