import 'package:firebase_api/model/student_model.dart';
import 'package:firebase_api/services/student_service.dart';
import 'package:flutter/material.dart';

class StudentController extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final RegExp nameRegex = RegExp(r'^[A-Z][a-zA-Z ]*$');
  final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  final nameControlller = TextEditingController();
  final emailControlller = TextEditingController();
  final courseControlller = TextEditingController();
  final StudentService _studentService = StudentService();
  List<StudentModel> student = [];
  bool isLoading = false;
  String? error;

  Future<void> getStudents() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      student = await _studentService.getStudents();
    } catch (e) {
      error = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> addStudent(StudentModel student) async {
    try {
      await _studentService.addStudent(student);
      await getStudents();
      clearFields();
    } catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }

  Future<void> updateStudent(StudentModel student) async {
    try {
      await _studentService.updateStudent(student);
      await getStudents();
      clearFields();
    } catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }

  Future<void> deleteStudent(String id) async {
    try {
      await _studentService.deleteStudent(id);
      await getStudents();
    } catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return "Add Name";
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "Add Email";
    }
    if (!emailRegex.hasMatch(value)) {
      return "enter correct email";
    }
    return null;
  }

  String? validateCourse(String? value) {
    if (value == null || value.isEmpty) {
      return "Add Course";
    }
    return null;
  }

  void clearFields()
  {
    nameControlller.clear();
    emailControlller.clear();
    courseControlller.clear();
  }
}
