import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:practice_2/const/colors.dart';
//import 'package:practice_2/controller/themecontroller.dart';
import 'package:practice_2/model/newuser_model.dart';
import 'package:practice_2/view/output_screen.dart';
import 'package:provider/provider.dart';
import '../components/textfield_Component.dart';
import '../controller/register_controller.dart';

class RegisterationScreen extends StatefulWidget {
  const RegisterationScreen({super.key});

  @override
  State<RegisterationScreen> createState() => _RegisterationScreenState();
}

class _RegisterationScreenState extends State<RegisterationScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = context.read<RegisterController>();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: white,
        title: Text("Register", style: GoogleFonts.aclonica(fontSize: 30)),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomTextField(
                  obscureText: false,
                  prefixIcon: Icon(Icons.person),
                  controller: controller.nameController,
                  hintText: "Enter Your Name",
                  borderRadius: 20,
                  validator: context.read<RegisterController>().validateName,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomTextField(
                  obscureText: false,
                  prefixIcon: Icon(Icons.mail),
                  controller: controller.emailController,
                  hintText: "Enter Your Email",
                  borderRadius: 20,
                  validator: context.read<RegisterController>().validateEmail,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomTextField(
                  obscureText: false,
                  prefixIcon: Icon(Icons.call),
                  controller: controller.phoneController,
                  hintText: "Enter Your Phone No",
                  borderRadius: 20,
                  validator: context.read<RegisterController>().phoneValidation,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomTextField(
                  obscureText: true,
                  prefixIcon: Icon(Icons.password),
                  controller: controller.passwordController,
                  hintText: "Enter Your Password",
                  borderRadius: 20,
                  validator: context
                      .read<RegisterController>()
                      .passwordValidate,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: CustomTextField(
                  obscureText: true,
                  prefixIcon: Icon(Icons.password),
                  controller: controller.confirmController,
                  hintText: "Confirm Password",
                  borderRadius: 20,
                  validator: context.read<RegisterController>().confirmPassword,
                ),
              ),

              FilledButton(
                onPressed: () {
                  if (controller.formKey.currentState!.validate()) {
                    controller.add(
                      NewuserModel(
                        name: controller.nameController.text,
                        email: controller.emailController.text,
                        phoneNo: controller.phoneController.text,
                        password: controller.passwordController.text,
                        confirmPassword: controller.confirmController.text,
                      ),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Register Succcesfully")),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => OutputScreen()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Failed toregister new user")),
                    );
                  }
                },
                style: FilledButton.styleFrom(
                  backgroundColor: black),
                child: Text(
                  "Sign UP",
                  style: GoogleFonts.aclonica(color: white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
