import 'package:flutter/material.dart';
import 'package:health_evo/Components/phone_textfield.dart';
import 'package:health_evo/Screens/set_up_screen1.dart';
import '../constant/app_image.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImage.login), // your image
              fit: BoxFit.cover,
            ),
          ),

          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    ///crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(AppImage.log),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      SizedBox(width: 180),
                      Column(
                        children: [
                          Text(
                            'Already a member ?',
                            style: TextStyle(color: Colors.white),
                          ),
                          ElevatedButton.icon(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color.fromARGB(192, 1, 4, 21),
                            ),
                            icon: Icon(Icons.forward, color: Colors.white),
                            label: Text(
                              'Login',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  /// TOP TEXT
                  const Padding(
                    padding: EdgeInsets.only(top: 70.0),
                    child: Text(
                      "Login to\nWellora",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  /// PUSH CONTENT DOWN
                  SizedBox(height: 50),

                  /// WHITE CONTAINER (FORM)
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
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        /// EMAIL
                        TextField(
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.mail),
                            labelText: "Email",
                            hintText: "example@gmail.com",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        CustomPhoneField(controller: phoneController),
                        const SizedBox(height: 20),

                        /// BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 45,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0D47A1),
                            ),
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (builder)=>SetUpScreen1()));
                            },
                            child: const Text(
                              "Register",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),
                        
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
