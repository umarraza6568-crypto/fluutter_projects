

import 'package:flutter/material.dart';
import 'package:flutter_application_4/Components/Language_Selecter.dart';
import 'package:flutter_application_4/Screens/onboarding_screen.dart';

 class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body:Stack(
          children: [
            Container(
              decoration: BoxDecoration(color: Color(0xFFE50A46)),
            ),
            Positioned.fill(
              child:Image.asset('assets/images/background.png',fit: BoxFit.cover,),
              )
              ,
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child:SizedBox(
                height: size.height*0.60,
                child: Image.asset('assets/images/lr2.png',
                fit:BoxFit.fill,
                ),
              ),
              ),
              Positioned(
                bottom: size.height*0.26
                ,
                left: 30,
                right: 30,
                child:Column(
                children: [
                   Text('Choose Your Language',
                   style:TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 38,
                    fontWeight: FontWeight.w600,
                   ) ,
                   maxLines: 2,
                   overflow: TextOverflow.ellipsis,
                   ),
                   SizedBox(height: 10,),
                   LanguageSelector(),
                ],
              )
              ),
              Positioned(
                  bottom: size.height*0.08,
                  right: 0,

                  child:Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                         Text('Continue',
                         style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                         ),
                         ),
                        SizedBox(width: 10,),
                         GestureDetector(
                          onTap: (){

                            Navigator.push(context, MaterialPageRoute(builder:(context)=>OnboardingScreen()
                            )
                            );

                          },
                        
                         child:Container(
                           height: 50,
                           width: 50,
                           decoration: BoxDecoration(
                            color: Color(0xFFE50A46),
                            shape: BoxShape.circle
                           ),
                           child: Icon(Icons.arrow_forward,
                           color: Colors.white,),
                         )
                    )
                      ],
                    )
                    ),
  
              BackButton(),

          ],
        ) ,
      ),
    );
  }
}