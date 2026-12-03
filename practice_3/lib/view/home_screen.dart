import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:practice_3/constant/colors/colors.dart';
import 'package:practice_3/constant/const_images/appimage.dart';
import 'package:practice_3/custom/clip.dart';
import 'package:practice_3/view/registration_screen.dart';
import '../components/button_omponent.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SizedBox(
                height: 320,
                child: Image.asset(Appimage.ellipse, fit: BoxFit.cover),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 320,
                color: Colors.black.withValues(alpha: 0.45),
              ),
            ),
            Positioned(
              top: 5,
              left: 5,
              right: 5,
              child: SizedBox(
                height: 320,
                child: Image.asset(Appimage.logo, fit: BoxFit.cover),
              ),
            ),
            Positioned(
              top: 130,
              left: 0,
              right: 0,
              child: ClipPath(
                clipper: CurveClipper(),
                child: Container(
                  height: 600,
                  decoration: BoxDecoration(color: Colors.white),
                ),
              ),
            ),
            Positioned(
              top: 360,
              right: 10,
              left: 10,
              child: Column(
                children: [
                  Text(
                    '"Give the gift of lifeDonate blood"',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.simonetta(
                      fontSize: 28,
                      color: maincolor,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: ButtonComponent(
                      gradient: null,
                      height: 40,
                      width: 225,
                      text: "Login",
                      color: maincolor,
                      borderRadius: 20,
                      style: GoogleFonts.aBeeZee(color: white),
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
                      gradient: null,
                      height: 40,
                      width: 225,
                      text: "Register",
                      color: maincolor,
                      borderRadius: 20,
                      style: GoogleFonts.aBeeZee(color: white),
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
