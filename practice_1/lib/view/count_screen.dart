import 'package:flutter/material.dart';
import 'package:practice_1/view/example.dart';
import '../controller/count_controller.dart';
import 'package:provider/provider.dart';

class CountScreen extends StatefulWidget {
  const CountScreen({super.key});

  @override
  State<CountScreen> createState() => _CountScreenState();
}

class _CountScreenState extends State<CountScreen> {
  @override
  Widget build(BuildContext context) {
    final countController = Provider.of<CountController>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: Text("Count App"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Consumer<CountController>(
              builder: (context, value, child) {
                return Text(
                  '${countController.count}',
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 45,
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FloatingActionButton(
                  heroTag: "decreement",
                  shape: CircleBorder(),
                  backgroundColor: Colors.blue,
                  onPressed: () {
                    countController.decreement();
                  },
                  child: Icon(Icons.remove),
                ),
              ],
            ),
          ),
          FloatingActionButton(
            heroTag: "navigate",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Example()),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        shape: CircleBorder(),
        heroTag: "increement",
        onPressed: () {
          countController.increment();
        },
        child: Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}
