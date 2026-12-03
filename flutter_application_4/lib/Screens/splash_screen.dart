import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_application_4/Screens/home_screen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  

  @override
  void initState()
  {
    super.initState();

    Timer(Duration(seconds: 3), (){
       Navigator.push(context, MaterialPageRoute(builder:(context)=>HomeScreen()
        )
       );
    }
    );
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        
        body: Container(
          decoration: BoxDecoration(
            color: Color(0xFFE50A46),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/logo.png'),
                  SizedBox(height: 25,),
                  Image.asset('assets/images/textofapp.png')
                ],
              ),
            ),
          ),
            
      );
  }
}