import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controller/student_controller.dart';
import '../model/student_model.dart';
import '../widgets/cutom_buton.dart';
import '../widgets/custom_field.dart';

class EditScreen extends StatefulWidget {
  final StudentModel student;

  const EditScreen({super.key, required this.student});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController courseController;

  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.student.name);

    emailController = TextEditingController(text: widget.student.email);

    courseController = TextEditingController(text: widget.student.course);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    courseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.read<StudentController>();

    return Scaffold(
      appBar: AppBar(title: const Text("Edit Student"), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.blue,
                    child: Icon(Icons.school, color: Colors.white, size: 40),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Update Student",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 30),

                  CustomField(
                    controller: nameController,
                    label: "Student Name",
                    icon: Icons.person,
                    validator: controller.validateName,
                  ),

                  const SizedBox(height: 20),

                  CustomField(
                    controller: emailController,
                    label: "Student Email",
                    icon: Icons.email,
                    //keyboardType: TextInputType.emailAddress,
                    validator: controller.validateEmail,
                  ),

                  const SizedBox(height: 20),

                  CustomField(
                    controller: courseController,
                    label: "Course",
                    icon: Icons.menu_book,
                    validator: controller.validateCourse,
                  ),

                  const SizedBox(height: 35),

                  CustomButton(
                    text: "Update Student",
                    icon: Icons.update,
                    onPressed: () async {
                      if (!formKey.currentState!.validate()) {
                        return;
                      }

                      StudentModel updatedStudent = StudentModel(
                        id: widget.student.id,
                        name: nameController.text.trim(),
                        email: emailController.text.trim(),
                        course: courseController.text.trim(),
                      );

                      await controller.updateStudent(updatedStudent);

                      if (!context.mounted) return;

                      if (controller.error == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Student Updated Successfully"),
                          ),
                        );

                        Navigator.pop(context);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(controller.error!)),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
