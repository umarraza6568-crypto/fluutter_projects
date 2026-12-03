import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:practice_3/components/button_omponent.dart';
import 'package:practice_3/components/iconbuttton.dart';
import 'package:practice_3/constant/colors/colors.dart';
import 'package:practice_3/constant/const_images/appimage.dart';
import 'package:practice_3/view/profile_screen.dart';
import 'package:practice_3/view/registration_screen.dart';
import 'package:practice_3/view/verification_screen.dart';
import '../components/text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: white,
        body: Column(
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
              "Login",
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
                          "Email",
                          style: GoogleFonts.roboto(color: formOutside),
                        ),
                        TextFieldComponent(
                          text: "Email",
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
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProfileScreen(),
                            ),
                          );
                        },
                        child: ButtonComponent(
                          height: 40,
                          gradient: button,
                          width: 350,
                          text: "Login To Blood Bank",
                          color: null,
                          borderRadius: 30,
                          style: GoogleFonts.roboto(color: white),
                        ),
                      ),
                      SizedBox(height: 10),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RegistrationScreen(),
                            ),
                          );
                        },
                        child: ButtonComponent(
                          height: 40,
                          width: 350,
                          text: "Sign Up",
                          color: null,
                          gradient: buttongradient,
                          borderRadius: 30,
                          style: GoogleFonts.roboto(color: black),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Align(
                      alignment: AlignmentGeometry.centerRight,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VerificationScreen(),
                            ),
                          );
                        },
                        child: Text(
                          "Forgot Password ?",
                          style: GoogleFonts.roboto(
                            color: black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    "Or Login With Your Social Accounts",
                    style: GoogleFonts.roboto(),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ButtonIcon(
                          icon: SvgPicture.asset('assets/icons/Group.svg'),
                        ),
                        SizedBox(width: 10),
                        ButtonIcon(
                          icon: SvgPicture.asset('assets/icons/facebook.svg'),
                        ),
                        SizedBox(width: 10),
                        ButtonIcon(
                          icon: SvgPicture.asset('assets/icons/instagram.svg'),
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
    );
  }
}
