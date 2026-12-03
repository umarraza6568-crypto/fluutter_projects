import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_api/model/student_model.dart';

class StudentService {
  final FirebaseFirestore _firebase = FirebaseFirestore.instance;

  final CollectionReference studentRefrence = FirebaseFirestore.instance
      .collection("students");

  Future<void> addStudent(StudentModel student) async {
    DocumentReference doc = studentRefrence.doc();

    StudentModel newStudent = StudentModel(
      id: doc.id,
      name: student.name,
      email: student.email,
      course: student.course,
    );

    await doc.set(newStudent.toJson());
  }

  Future<List<StudentModel>> getStudents() async {
    QuerySnapshot snapshot = await studentRefrence.get();
    return snapshot.docs.map((doc) {
      return StudentModel.fromJson(doc.data() as Map<String, dynamic>, doc.id);
    }).toList();
  }

  Future<void> updateStudent(StudentModel student) async {
    await studentRefrence.doc(student.id).update(student.toJson());
  }

  Future<void> deleteStudent(String id) async {
    await studentRefrence.doc(id).delete();
  }
}
