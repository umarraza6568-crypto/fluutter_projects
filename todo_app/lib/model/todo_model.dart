enum TodoPriority { low, medium, high }

class Todo {
  int id;
  String title;
  bool completed;
  TodoPriority priority;

  Todo({
    required this.id,
    required this.title,
    this.completed = false,
    required this.priority,
  });
}