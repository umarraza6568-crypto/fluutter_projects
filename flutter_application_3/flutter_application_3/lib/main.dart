import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_application_3/button_component.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
   ///final shortestSide  = size.shortestSide;
    return Scaffold(
      body: Stack(
        children: [
          /// Background Image
          SizedBox.expand(
            child: Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.cover,
            ),
          ),
          /// Blur Layer
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
            child: Container(
              color: Colors.black.withOpacity(0.3),
            ),
          ),
          /// Main Content
         SafeArea(
  child: LayoutBuilder(
    builder: (context, constraints) {
      return SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight,
          ),
          child: IntrinsicHeight(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  SizedBox(height: size.height * 0.05),

                  /// Logo Row
                  Row(
                    children: [
                      Container(
                        height: size.shortestSide * 0.22,
                        width: size.shortestSide * 0.22,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: const DecorationImage(
                            image: AssetImage("assets/images/logo.png"),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      SizedBox(width: size.width * 0.08),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "SoulFul GLO",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: size.width * 0.06,
                            ),
                          ),
                          Text(
                            "Far East Healing Sounds",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: size.width * 0.04,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: size.height * 0.08),

                  /// Glass Card
                  Container(
                    padding: EdgeInsets.all(size.width * 0.05),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white.withOpacity(0.4),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Sign up & unlock your relaxation journey.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: size.width * 0.055,
                          ),
                        ),
                        SizedBox(height: size.height * 0.015),
                        Text(
                          "Access your personalized sound library and mindfulness tools.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: size.width * 0.035,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: size.height * 0.04),

                Padding(
                  padding:EdgeInsets.symmetric(horizontal: 16 ),
                   child: Column(
                     children: [
                       CustomButton (
                        name: "Sign in with Facebook",
                        color: Colors.blue,
                        onPressed: () {},
                        icon: Icons.facebook,
                        borderRadius: BorderRadius.circular(12),
                        textcolor: Colors.white,),
                        SizedBox(height: 12),
                                         
                        CustomButton(
                        name: "Sign in with Google",
                        color: Colors.white,
                        onPressed: () {},
                        icon: Icons.g_mobiledata,
                        borderRadius: BorderRadius.circular(12),
                        textcolor: Colors.black,),
                        SizedBox(height: 12),
                        CustomButton(
                        name: "Sign in with Apple",
                        color: Colors.black,
                        onPressed: () {},
                        icon: Icons.apple,
                        borderRadius: BorderRadius.circular(12),
                        textcolor: Colors.white,),
                       SizedBox(height: 12),
                        CustomButton(
                        name: "Create a New Account",
                        color: const Color.fromARGB(234, 218, 134, 1),
                        onPressed: () {},
                        icon: null,
                        borderRadius: BorderRadius.circular(12),
                        textcolor: Colors.white,
                    ),
                       SizedBox(height: 12),                 
                        CustomButton(
                        name: "I already have an account",
                        color: Colors.white.withOpacity(0.2),
                        onPressed: () {},
                        icon: null,
                        borderRadius: BorderRadius.circular(12),
                        textcolor: Colors.white,
                                         ),
                     ],
                   ),
                ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ),
      );
    },
  ),
)
 ],
      ),
    );
  }
}