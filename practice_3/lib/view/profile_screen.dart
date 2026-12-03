import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:practice_3/components/dropdownd_component.dart';
import 'package:practice_3/components/text_field.dart';
import 'package:practice_3/constant/colors/colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Scaffold(
        backgroundColor: white,
        appBar: AppBar(
          backgroundColor: appbarcolor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.directional(
              bottomStart: Radius.circular(30),
              bottomEnd: Radius.circular(30),
            ),
          ),
          automaticallyImplyLeading: false,
          leading: IconButton(
            onPressed: () {},
            icon: Icon(Icons.arrow_back_ios_new_sharp),
          ),
          title: Text("Create Profile"),
        ),
        body: Column(
          children: [
            SizedBox(height: 20),
            Container(
              height: 80,
              width: 80,
              child: CircleAvatar(
                backgroundImage: AssetImage('assets/images/avatar.png'),
                child: Align(
                  alignment: AlignmentGeometry.bottomCenter,
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: black,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Icon(Icons.edit, color: white),
                  ),
                ),
              ),
            ),
            Form(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Name"),
                        TextFieldComponent(
                          text: "Name",
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: formOutside),
                          hintStyle: GoogleFonts.roboto(),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Age"),
                        TextFieldComponent(
                          text: "23",
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: formOutside),
                          hintStyle: GoogleFonts.roboto(),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Gender"),
                        TextFieldComponent(
                          text: "Male",
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: formOutside),
                          hintStyle: GoogleFonts.roboto(),
                        ),
                      ],
                    ),
                  ),
                  Column(children: [DropdowndComponent()]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
