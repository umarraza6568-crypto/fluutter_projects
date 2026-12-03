import 'package:firebase_api/model/user_model.dart';
import 'package:firebase_api/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthController extends ChangeNotifier {
  List<UserModel> users = [];
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isLoading = false;
  String? error;
  final RegExp nameRegex = RegExp(r'^[A-Z][a-zA-Z ]*$');

  final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  final RegExp passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&^#()_+\-=\[\]{};:"\\|,.<>/~`])[A-Za-z\d@$!%*?&^#()_+\-=\[\]{};:"\\|,.<>/~`]{8,}$',
  );

  final AuthService _authService = AuthService();
  //Validation
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter your name.";
    }

    if (!nameRegex.hasMatch(value.trim())) {
      return "Name must start with a capital letter.";
    }

    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter your email.";
    }

    if (!emailRegex.hasMatch(value.trim())) {
      return "Enter a valid email address.";
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter your password.";
    }

    if (!passwordRegex.hasMatch(value)) {
      return "Password must be at least 8 characters and include uppercase, lowercase, number, and special character.";
    }

    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Confirm your password.";
    }

    if (value != passwordController.text) {
      return "Passwords do not match.";
    }

    return null;
  }

  //Register
  Future<bool> register() async {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    isLoading = true;
    notifyListeners();
    error = null;
    try {
      await _authService.register(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      clearFields();
      return true;
    } catch (e) {
      error = e.toString();
    }
    isLoading = false;
    notifyListeners();
    return false;
  }

  void clearFields() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    confirmController.clear();
  }

  Future<bool> login() async {
    if (!formKey.currentState!.validate()) {
      return false;
    }
    isLoading = true;
    notifyListeners();
    try {
      await _authService.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      clearFields();

      return true;
    } on FirebaseAuthException catch (e) {
      error = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getUsers() async {
    try {
      users = await _authService.getUsers();
      notifyListeners();
    } catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }
}
