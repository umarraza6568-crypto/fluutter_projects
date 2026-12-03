import 'package:flutter/foundation.dart ';
import 'package:flutter/material.dart';
import 'package:practice_2/model/newuser_model.dart';

class RegisterController with ChangeNotifier {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  List<NewuserModel> users = [];
  RegExp emailRegExp = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  RegExp phoneRegExp = RegExp(r'^03[0-9]{9}$');
  RegExp passwordRegExp = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&^#()_+\-=\[\]{};:"\\|,.<>\/])[A-Za-z\d@$!%*?&^#()_+\-=\[\]{};:"\\|,.<>\/]{8,}$',
  );

  void add(NewuserModel user) {
    users.add(user);
    notifyListeners();
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return "Enter your name ";
    }
    if (!RegExp(r'^[A-Z]+$').hasMatch(value)) {
      return "Name must contain only uppercase letters";
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "enter Email";
    }
    if (!emailRegExp.hasMatch(value)) {
      return "please add valid email address";
    }

    String newEmail = value.trim().toLowerCase();

    bool exist = (users.any(
      (user) => user.email.trim().toLowerCase() == newEmail,
    ));

    if (exist) {
      return "email already exists";
    }
    return null;
  }

  String? phoneValidation(String? value) {
    if (value == null || value.isEmpty) {
      return "enter phone number ";
    }
    if (!phoneRegExp.hasMatch(value)) {
      return "please use correect format";
    }
    return null;
  }

  String? passwordValidate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "please fill this form field";
    }
    if (!passwordRegExp.hasMatch(value)) {
      return "Password must contain:\n"
          "• At least 8 characters\n"
          "• One uppercase letter\n"
          "• One lowercase letter\n"
          "• One number\n"
          "• One special character";
    }
    return null;
  }

  String? confirmPassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Confirm your password";
    }
    if (value != passwordController.text.trim()) {
      return "plaese enter wright password ";
    }
    return null;
  }

  void delete(int index)
  {
    users.removeAt(index);
    notifyListeners();

  }
}
