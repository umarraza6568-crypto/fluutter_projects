import 'package:flutter/material.dart';
import 'package:health_evo/Components/custom_text_field.dart';
import 'package:health_evo/Components/getstartedbutton.dart';
import 'package:health_evo/Screens/set_up_screen2.dart';
import 'package:health_evo/constant/app_image.dart';

class SetUpScreen1 extends StatelessWidget {
  const SetUpScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImage.login),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Set up profile',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 40),
                  Text(
                    'What should we call you',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  SizedBox(height: 50),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    child: Column(
                      children: [
                        CustomTextField(
                          label: "First Name",
                          hint: 'Eg.John',
                          prefixIcon: null,
                          suffixIcon: Icons.remove_red_eye_outlined,
                        ),
                        SizedBox(height: 5),
                        CustomTextField(
                          label: "Last Name",
                          hint: 'Eg.Doe',
                          prefixIcon: null,
                        ),
                        SizedBox(height: 250),
                        Getstartedbutton(
                          text: 'Continue',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SetUpScreen2(),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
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
