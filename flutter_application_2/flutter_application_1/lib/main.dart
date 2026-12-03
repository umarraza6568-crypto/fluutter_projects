import 'package:flutter/material.dart';


void main()
{
  runApp(MyApp());
}


class MyApp extends StatelessWidget{
  Widget build(BuildContext context)
  {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("first app"),
          centerTitle: true,
        ), 
        body:Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 30,
              width:70,
              child: Text("hello1",textAlign: TextAlign.center,),
              color: Colors.blueAccent,
            ),
            Container(
               height: 30,
              width:70,
              child: Text("hello2",textAlign: TextAlign.center,),
              color: const Color.fromARGB(255, 255, 68, 84),
            ),
            Container(
              height: 30,
              width:70,
              child: Text("hello3",textAlign: TextAlign.center,),
              color: Colors.blueAccent,
            ) ,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 50,
                  width:50,
                  color: Colors.amber,
                ),
                 Container(
                  height: 50,
                  width:50,
                  color: Colors.amber,
                )
              ],
            )
          ],
        ),
        
      ),
    );
  }
}