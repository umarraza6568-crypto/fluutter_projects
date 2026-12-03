//import 'dart:nativewrappers/_internal/vm/lib/math_patch.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import '../controller/counter_controller.dart';
import '../controller/color_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Random random = Random();
  final CounterController controller = CounterController();
  final ColorController cont = ColorController();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: cont.colours[cont.scaffold],
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: Text("My Counter App"),
          centerTitle: true,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 106, 188, 149),
                borderRadius: BorderRadius.circular(80),
              ),
              child: Center(
                child: Text(
                  '${controller.count}',
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  backgroundColor: Colors.lightGreen,
                  foregroundColor: Colors.green,
                  hoverColor: Colors.lime,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(80),
                  ),
                  onPressed: () {
                    setState(() {
                      controller.add();
                      cont.changeColor();
                    });
                  },
                  child: Icon(Icons.add),
                ),
                SizedBox(width: 30),
                FloatingActionButton(
                  backgroundColor: Colors.lightGreen,
                  foregroundColor: Colors.green,
                  hoverColor: Colors.lime,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(80),
                  ),
                  onPressed: () {
                    setState(() {
                      controller.subtract();
                      cont.changeColor();
                    });
                  },
                  child: Icon(Icons.remove),
                ),
              ],
            ),
            SizedBox(height: 5),
            Container(
              height: 50,
              width: 80,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(80),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  backgroundColor: Colors.lightGreen,
                  foregroundColor: Colors.green,
                  hoverColor: Colors.lime,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(80),
                  ),
                  onPressed: () {
                    setState(() {
                      controller.multiply();
                      cont.changeColor();
                    });
                  },
                  child: Icon(Icons.close),
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  backgroundColor: Colors.lightGreen,
                  foregroundColor: Colors.green,
                  hoverColor: Colors.lime,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(80),
                  ),
                  onPressed: () {
                    setState(() {
                      controller.restart();
                      cont.changeColor();
                    });
                  },
                  child: Icon(Icons.restore),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
