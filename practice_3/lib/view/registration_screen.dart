import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:practice_3/components/button_omponent.dart';
import 'package:practice_3/constant/colors/colors.dart';
import 'package:practice_3/constant/const_images/appimage.dart';
import 'package:practice_3/view/login_screen.dart';
import '../components/text_field.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back_ios_new),
                  ),
                  SizedBox(width: 40),
                  Container(
                    width: 220,
                    height: 150,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(Appimage.logo),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                "Sign Up",
                style: GoogleFonts.roboto(
                  color: maincolor,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Form(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Name",
                            style: GoogleFonts.roboto(color: formOutside),
                          ),
                          TextFieldComponent(
                            text: "Name",
                            hintStyle: GoogleFonts.roboto(
                              color: formfieldTextColor,
                            ),
                            borderRadius: BorderRadius.all(
                              Radius.elliptical(12, 12),
                            ),
                            borderSide: BorderSide(color: maincolor, width: 2),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Email/Phone No",
                            style: GoogleFonts.roboto(color: formOutside),
                          ),
                          TextFieldComponent(
                            text: "Email/Phone No",
                            hintStyle: GoogleFonts.roboto(
                              color: formfieldTextColor,
                            ),
                            borderRadius: BorderRadius.all(
                              Radius.elliptical(12, 12),
                            ),
                            borderSide: BorderSide(color: maincolor, width: 2),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Password",
                            style: GoogleFonts.roboto(color: formOutside),
                          ),
                          TextFieldComponent(
                            text: "Password",
                            hintStyle: GoogleFonts.roboto(
                              color: formfieldTextColor,
                            ),
                            borderRadius: BorderRadius.all(
                              Radius.elliptical(12, 12),
                            ),
                            borderSide: BorderSide(color: maincolor, width: 2),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        ButtonComponent(
                          height: 40,
                          gradient: button,
                          width: 350,
                          text: "Sign Up",
                          color: null,
                          borderRadius: 30,
                          style: GoogleFonts.roboto(color: white),
                        ),
                        SizedBox(height: 10),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                            );
                          },
                          child: ButtonComponent(
                            height: 40,
                            width: 350,
                            text: "Login",
                            color: null,
                            gradient: buttongradient,
                            borderRadius: 30,
                            style: GoogleFonts.roboto(color: black),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 250,
                      child: ExpansionTile(
                        title: Text("Terms And Condition"),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Text(
                              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec sed quam eros. Donec at eros lorem. Vestibulum vel ultricies quam, non vestibulum quam. Pellentesque scelerisque lectus sed enim molestie vehicula. Donec posuere velit diam, eu placerat nisi tempus sit amet. Nam ipsum sapien, consequat id fringilla id, tempus sed est. In faucibus ipsum nisl, ut faucibus risus dapibus ac. Quisque rutrum eros non arcu placerat vestibulum. Suspendisse nec eleifend mauris. Proin eu imperdiet enim, vel facilisis ex. Quisque sodales nulla non quam tincidunt, non suscipit felis convallis. Phasellus laoreet non diam a interdum. Nunc mi lectus, maximus eget libero non, interdum ultrices metus. Maecenas finibus semper finibus",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
