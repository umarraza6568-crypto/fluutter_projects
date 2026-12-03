import 'package:flutter/material.dart';

class Backwardbutton extends StatelessWidget {
  const Backwardbutton({super.key});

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