
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:p2/model/todo_model.dart';

class TodoCubit extends Cubit<List<TodoModel>> {
  TodoCubit()
      : super([]);

  // Add Task
  void addTask(String title) {
    final newTask = TodoModel(title: title, );
    emit([...state, newTask]);
  }

  // Update Task
  // void updateTask(int index, String newTitle) {
  //   if (newTitle.trim().isEmpty) return;

  //   final updatedTasks = [...state];

  //   updatedTasks[index] = updatedTasks[index].copyWith(
  //     title: newTitle.trim(),
  //   );

  //   emit(updatedTasks);
  // }

  // Delete Task
  void deleteTask(int index) {
    final updatedTasks = [...state];

    updatedTasks.removeAt(index);

    emit(updatedTasks);
  }

  // Toggle Task Completion
  void toggleTask(int index) {
    final updatedTasks = [...state];

    final task = updatedTasks[index];

    updatedTasks[index] = task.copyWith(
      iscompleted: !task.iscompleted,
    );

    emit(updatedTasks);
  }
}
