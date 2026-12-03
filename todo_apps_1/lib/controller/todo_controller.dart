import '../model/todo_model.dart';

class TodoController {
  List<MyTodo> todos = [];

  void addtodo(MyTodo todo) {
    todos.add(todo);
  }

  void delete(int index) {
    todos.removeAt(index);
  }
}
