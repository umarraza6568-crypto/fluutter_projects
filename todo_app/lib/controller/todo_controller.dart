import '../model/todo_model.dart';

class TodoController {
  List<Todo> todos = [];

  void addTodo(Todo todo) {
    todos.add(todo);
  }

  void deleteTodo(int index) {
    todos.removeAt(index);
  }

  void toggleComplete(int index) {
    todos[index].completed = !todos[index].completed;
  }
}