import 'package:flutter/material.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_application_4/Screens/register_screen.dart';


void main()
{
  runApp(MyApp());
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
                height: size.height*0.45,
                child: Image.asset('assets/images/lowerimage.png',
                fit:BoxFit.fill,
                ),
              ),
              ),

              Positioned(
                bottom: size.height*0.18,
                left: 30,
                right:30 ,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Welcome",style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w900,
                      fontSize: 40
                    ),
                    ),
                    SizedBox(
                      height:10,
                    ),
                    Text(
                      'Your personal Daily Wellness & Journaling',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize:14
                      ),
                    ),
                    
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

                            Navigator.push(context, MaterialPageRoute(builder:(context)=>RegisterScreen()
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
                    )
          ],
        ),
      ),
    );
  }
}