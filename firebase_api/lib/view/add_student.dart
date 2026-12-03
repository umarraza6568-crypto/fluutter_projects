import 'package:firebase_api/controller/student_controller.dart';
import 'package:firebase_api/model/student_model.dart';
import '../widgets/cutom_buton.dart';
import 'package:firebase_api/widgets/custom_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddStudent extends StatefulWidget {
  const AddStudent({super.key});

  @override
  State<AddStudent> createState() => _AddStudentState();
}

class _AddStudentState extends State<AddStudent> {
  @override
  Widget build(BuildContext context) {
    final controller = context.watch<StudentController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Student"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),

              const Icon(Icons.person_add_alt_1, size: 90, color: Colors.blue),

              const SizedBox(height: 20),

              const Text(
                "Student Registration",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 35),

              CustomField(
                controller: controller.nameControlller,
                label: "Student Name",
                icon: Icons.person,
                validator: controller.validateName,
              ),

              const SizedBox(height: 20),

              CustomField(
                controller: controller.emailControlller,
                label: "Student Email",
                icon: Icons.email,
                validator: controller.validateEmail,
              ),

              const SizedBox(height: 20),

              CustomField(
                controller: controller.courseControlller,
                label: "Course",
                icon: Icons.school,
                validator: controller.validateCourse,
              ),

              const SizedBox(height: 35),

              CustomButton(
                text: "Save Student",
                icon: Icons.save,
                onPressed: () async {
                  if (!controller.formKey.currentState!.validate()) {
                    return;
                  }

                  StudentModel student = StudentModel(
                    id: "",
                    name: controller.nameControlller.text.trim(),
                    email: controller.emailControlller.text.trim(),
                    course: controller.courseControlller.text.trim(),
                  );

                  await controller.addStudent(student);

                  if (!context.mounted) return;

                  if (controller.error == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Student Added Successfully"),
                        backgroundColor: Colors.green,
                      ),
                    );

                    Navigator.pop(context);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(controller.error!),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
