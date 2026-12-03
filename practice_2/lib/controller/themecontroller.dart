import 'package:flutter/material.dart';

class Themecontroller with ChangeNotifier{
   ThemeMode themeMode = ThemeMode.light;

   void togleTheme()
   {
    themeMode== ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
     notifyListeners();
   }

}