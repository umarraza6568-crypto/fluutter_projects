import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import '../controller/slider_controller.dart';
import 'package:provider/provider.dart';

class Example extends StatefulWidget {
  const Example({super.key});

  @override
  State<Example> createState() => _ExampleState();
}

class _ExampleState extends State<Example> {
  @override
  Widget build(BuildContext context) {
    final slideController = Provider.of<SliderController>(context);
    return Scaffold(
      appBar: AppBar(title: Text("example")),
      body: Column(
        children: [
          Slider(
            min: 0.0,
            max: 1.0,
            value: slideController.value,
            onChanged: (val) {
              slideController.setValue(val);
            },
          ),
          Row(
            children: [
              Expanded(
                child: Opacity(
                  opacity: slideController.value,
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(color: Colors.green),
                    child: Text("Container 1"),
                  ),
                ),
              ),
              Expanded(
                child: Opacity(
                  opacity: slideController.value,
                  child: Container(
                    height: 100,
                    decoration: BoxDecoration(color: Colors.red),
                    child: Text("Container 1"),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
