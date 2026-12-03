import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/todo_cubit.dart';
import 'package:p2/model/todo_model.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('My Todo App'), centerTitle: true),

      body: BlocBuilder<TodoCubit, List<TodoModel>>(
        builder: (context, tasks) {
          if (tasks.isEmpty) {
            return const Center(
              child: Text('No tasks yet. Add your first task!'),
            );
          }

          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];

              return ListTile(
                leading: Checkbox(
                  value: task.iscompleted,
                  onChanged: (_) {
                    context.read<TodoCubit>().toggleTask(index);
                  },
                ),

                title: Text(
                  task.title,
                  style: TextStyle(
                    decoration: task.iscompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),

                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    context.read<TodoCubit>().deleteTask(index);
                  },
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (dialogContext) {
              return AlertDialog(
                title: const Text('Add Task'),

                content: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: 'Enter task name',
                  ),
                ),

                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    child: const Text('Cancel'),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      final title = controller.text.trim();

                      if (title.isNotEmpty) {
                        context.read<TodoCubit>().addTask(title);
                        controller.clear();
                        Navigator.pop(dialogContext);
                      }
                    },
                    child: const Text('Add'),
                  ),
                ],
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
