class TodoModel {
  final String title;
  final bool iscompleted;

  TodoModel({required this.title, this.iscompleted = false});
  TodoModel copyWith({String? title, bool? iscompleted}) {
    return TodoModel(
      title: title ?? this.title,
      iscompleted: iscompleted ?? this.iscompleted,
    );
  }
}
