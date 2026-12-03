import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
   return Scaffold( 
   backgroundColor: Colors.white,
  floatingActionButton:  FloatingActionButton(onPressed: (){},
   child: Text("<")
   ),
   floatingActionButtonLocation:FloatingActionButtonLocation.startFloat,
   );
  }
}