import 'dart:async';

import 'package:flutter/material.dart';
import 'package:health_evo/Screens/getstarted.dart';


class SaplashScreen extends StatefulWidget {
  const SaplashScreen({super.key});

  @override
  State<SaplashScreen> createState() => _SapllashScreenState();
}

class _SapllashScreenState extends State<SaplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 3), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Getstarted()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/Splash.png'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
