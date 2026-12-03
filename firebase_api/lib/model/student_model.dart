class StudentModel {
  final String id;
  final String name;
  final String email;
  final String course;

  StudentModel({
    required this.id,
    required this.name,
    required this.email,
    required this.course,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json, String id) {
    return StudentModel(
      id: id,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      course: json['course'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "email": email, "course": course};
  }
}
