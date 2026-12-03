import 'package:flutter/material.dart';
import 'package:practice_2/controller/register_controller.dart';
//import 'package:practice_2/controller/themecontroller.dart';
import 'package:practice_2/view/registration_screen.dart';
import 'package:provider/provider.dart';
import './themes/lighttheme.dart';
import './themes/darktheme.dart';
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   // final themeController = context.watch<Themecontroller>();
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => RegisterController()),
      //ChangeNotifierProvider(create: (_) => Themecontroller())
      ],
      child: MaterialApp(
        theme:lightTheme ,
        darkTheme: darkTheme,
        themeMode: ThemeMode.system,
        debugShowCheckedModeBanner: false,
        home: RegisterationScreen(),   
      ),);
    
  }
}
