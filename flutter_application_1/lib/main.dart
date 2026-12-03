import 'package:flutter/material.dart';

void main()
{
  runApp(MyApp());
}

class MyApp extends StatelessWidget
{
  @override
  Widget build(BuildContext context)
  {
    return   MaterialApp(
      title: "my app",
      home: Scaffold(
        drawer: Drawer(),
        backgroundColor: Colors.blue,
        appBar:AppBar(
          title: Text("AppBar"),
          centerTitle: true,
          backgroundColor: Colors.lightBlue,
        ),
        body: Center(
          child: Container(
          height: 500,
          width: 500,
          decoration: BoxDecoration(
            color: Colors.cyan,
            borderRadius: BorderRadius.circular(20)
          ),
          child: Center(
           child:Container(
            height: 200,
            width: 200,
            color: Colors.blueGrey,
            child: Text(
              "This is a container inside a container"
              ,textAlign: TextAlign.center,
              style: TextStyle(
                 fontSize: 30
              ),
            ),
           ),
          ),
         ),
        )
      ),
    );
  }
}
