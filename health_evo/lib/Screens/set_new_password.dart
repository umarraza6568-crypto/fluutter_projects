import 'package:flutter/material.dart';
import 'package:health_evo/Components/custom_text_field.dart';
import 'package:health_evo/Components/getstartedbutton.dart';
import 'package:health_evo/Screens/otp_screen.dart';
import 'package:health_evo/constant/app_image.dart';

class SetNewPassword extends StatelessWidget {
  const SetNewPassword({super.key});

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
                    'Set New',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Password',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 40),
                  Text(
                    'At least 8 characters and should not be similar to previous ones',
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
                          label: "New Password",
                          hint: 'Enter new password',
                          prefixIcon: null,
                          suffixIcon: Icons.remove_red_eye_outlined,
                        ),
                        SizedBox(height: 5),
                        CustomTextField(
                          label: "Confirm Password",
                          hint: 'Re-Enter password',
                          prefixIcon: null,
                        ),
                        SizedBox(height: 10),
                        Getstartedbutton(
                          text: 'Reset Password',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OtpScreen(),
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
