import 'package:flutter/material.dart';
import 'package:practice_1/controller/count_controller.dart';
import 'package:practice_1/controller/slider_controller.dart';
import 'package:practice_1/view/count_screen.dart';
import 'package:provider/provider.dart';

enum Gender { male, female }

void main() {
  runApp(MyApp());
}
/*
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> items = List.generate(
      10,
      (index) => 'Items ${index + 1}',
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: ListView.builder(
          itemCount: 10,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.all(4.0),
            child: ListTile(
              tileColor: index.isEven ? Colors.cyan : Colors.greenAccent,
              title: Text('hi this is ${index}'),
              subtitle: Text('subtitle ${index}'),
            ),
          ),
        ),
      ),
    );
  }
}
*/
/*
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> items = List.generate(
      100,
      (index) => ('Items ${index + 1}'),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 143, 220, 220),
          title: Text("Gridview"),
        ),
        body: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 2,
            mainAxisSpacing: 4,
            childAspectRatio: 2,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) => Card(
            color: index.isEven
                ? const Color.fromARGB(255, 133, 169, 232)
                : const Color.fromARGB(255, 237, 216, 140),
            child: Center(child: Text(items[index])),
          ),
        ),
      ),
    );
  }
}
*/
/*
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final nameController = TextEditingController();
  bool checked = false;
  Gender gender = Gender.male;
  final cities = [
    "Lahore",
    "Gujrwala",
    "Gujrat",
    "Sialkot",
    "Multan",
    "Peshawar",
  ];
  String? city;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 146, 193, 232),
          title: Text("InputWidgets"),
        ),
        body: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(label: Text("Enter Your Name")),
            ),
            ElevatedButton(
              onPressed: () {
                nameController.text;
              },
              child: Text("Ok"),
            ),
            Checkbox(
              value: checked,
              onChanged: (value) {
                setState(() {
                  checked = value!;
                });
              },
            ),
            RadioGroup<Gender>(
              groupValue: gender,
              onChanged: (value) {
                setState(() {
                  gender = value!;
                });
              },
              child: Row(
                children: [
                  Radio(value: Gender.male),
                  Text(" Male"),
                  SizedBox(width: 10),
                  Radio(value: Gender.female),
                  Text("Female"),
                ],
              ),
            ),
            Column(
              children: [
                DropdownButton(
                  hint: Text("Select Your Cities"),
                  value: city,
                  items: cities
                      .map(
                        (e) =>
                            DropdownMenuItem<String>(value: e, child: Text(e)),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      city = value;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
*/

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CountController()),
        ChangeNotifierProvider(create: (_) => SliderController()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: CountScreen(),
      ),
    );
  }
}
