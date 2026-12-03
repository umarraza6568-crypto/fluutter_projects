import 'package:flutter/material.dart';

void main()
{
  runApp(const MyApp());
}


class MyApp extends StatelessWidget{

     const MyApp({super.key});
     @override
  Widget build(BuildContext context)
  {
    return MaterialApp(
      home: Scaffold(
        drawer: Drawer(
        ),
        appBar:AppBar(
          backgroundColor: const Color.fromARGB(255, 97, 204, 120),
          title: Text("wecome to caltrack"),
          centerTitle: true,
        ),
        bottomNavigationBar:BottomNavigationBar(
          backgroundColor: const Color.fromARGB(255, 97, 204, 120),
          currentIndex:1,
         items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: "call",

            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: "message",
            ),
             BottomNavigationBarItem(
            icon: Icon(Icons.search),
             label: "search",
            )
            ],
            ),

            body: ListView(
              children:const <Widget> [
                ListTile(title: Text("umar raza",style: TextStyle(fontSize: 24),),),
                ListTile(title: Text("umar raza",style: TextStyle(decoration: TextDecoration.lineThrough,
                 decorationColor: Colors.red,
                  decorationThickness: 5),),),
                ListTile(title: Text("umar raza",style: TextStyle(decoration: TextDecoration.overline),),),
                ListTile(title: Text("umar raza",style: TextStyle(decoration: TextDecoration.underline),),),
                ListTile(title: Text("umar raza", style: TextStyle(shadows: [
                  Shadow(color:Color.fromARGB(255, 206, 17, 17),blurRadius:7,
                  offset: Offset(0,-10)), 
                ]
                ),
                ),
                ),
                ListTile(title: Text("umar raza",style: TextStyle(color: Color.fromARGB(255, 33, 243, 82)),),),
                ListTile(title: Text("umar raza",style: TextStyle(backgroundColor: Colors.blue),),),
                ListTile(title: Text("umar raza",style: TextStyle(letterSpacing: 5),),),
                ListTile(title: Text("umar raza",style: TextStyle(wordSpacing: 30),),),
                ListTile(title: Text("umar raza",style: TextStyle(fontWeight: FontWeight.bold),),),
                ListTile(title: Text("umar raza hi its an overflow example i dont know what happen",overflow: TextOverflow.ellipsis,),),
                ListTile(title: Text("umar raza",textAlign: TextAlign.center,),),
                ListTile(title: Text("umar raza",textAlign: TextAlign.end,),),
                ListTile(title: Text("umar raza",textAlign: TextAlign.start,),),
                ListTile(title: Text.rich(
                  TextSpan(
                    text: "Umar",
                    style: TextStyle(color: Colors.red),
                    children: [
                      TextSpan(
                        text: "Raza",
                        style: TextStyle(color: Color.fromARGB(255, 67, 64, 255))
                      )
                    ]
                   )
                  ),),
              ],
            ), 
      ),  
    );
  }

}