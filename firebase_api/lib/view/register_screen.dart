import 'package:firebase_api/controller/auth_controller.dart';
import 'package:firebase_api/view/login_scree.dart';
import '../widgets/cutom_buton.dart';
import 'package:firebase_api/widgets/custom_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = context.watch<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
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
                "Create Account",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              Text(
                "Register to continue",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              const SizedBox(height: 35),

              CustomField(
                controller: controller.nameController,
                label: "Full Name",
                icon: Icons.person_outline,
                validator: controller.validateName,
              ),

              const SizedBox(height: 20),

              CustomField(
                controller: controller.emailController,
                label: "Email",
                icon: Icons.email_outlined,
                validator: controller.validateEmail,
              ),

              const SizedBox(height: 20),

              CustomField(
                controller: controller.passwordController,
                label: "Password",
                icon: Icons.lock_outline,
                obscureText: true,
                validator: controller.validatePassword,
              ),

              const SizedBox(height: 20),

              CustomField(
                controller: controller.confirmController,
                label: "Confirm Password",
                icon: Icons.lock_reset,
                obscureText: true,
                validator: controller.validateConfirmPassword,
              ),

              const SizedBox(height: 35),

              CustomButton(
                text: "Register",
                icon: Icons.person_add,
                onPressed: () async {
                  bool success = await controller.register();

                  if (!context.mounted) return;

                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Registration Successful"),
                        backgroundColor: Colors.green,
                      ),
                    );

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  } else if (controller.error != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(controller.error!),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
                child: const Text(
                  "Already have an account? Login",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
