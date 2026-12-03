import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:practice_3/components/button_omponent.dart';
import 'package:practice_3/constant/colors/colors.dart';
import '../constant/const_images/appimage.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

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
                    height: 150,
                    width: 220,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(Appimage.logo),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Text(
                    "Verification Code",
                    style: GoogleFonts.roboto(
                      color: maincolor,
                      fontWeight: FontWeight.bold,
                      fontSize: 34,
                    ),
                  ),
                  Text(
                    "we have sent the verification \n code to your Mobile Number",
                    style: GoogleFonts.roboto(
                      color: black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Pinput(
                  defaultPinTheme: PinTheme(
                    height: 60,
                    width: 60,
                    textStyle: GoogleFonts.roboto(
                      color: black,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: maincolor),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  length: 4,
                ),
              ),
              Text("Didnn't recieve the code ?", style: GoogleFonts.roboto()),
              SizedBox(height: 100),
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ButtonComponent(
                      height: 50,
                      width: double.infinity,
                      text: "Continue",
                      color: null,
                      borderRadius: 20,
                      style: TextStyle(color: white),
                      gradient: button,
                    ),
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
            ],
          ),
        ),
      ),
    );
  }
}
