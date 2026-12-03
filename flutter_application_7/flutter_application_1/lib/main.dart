import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

final urls = [
  'https://images.unsplash.com/photo-1469474968028-56623f02e42e?q=80&w=1174&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
  'https://images.unsplash.com/photo-1782178394419-1c3d6cb6b6fd?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
  'https://images.unsplash.com/photo-1469474968028-56623f02e42e?q=80&w=1174&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
  'https://images.unsplash.com/photo-1469474968028-56623f02e42e?q=80&w=1174&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
];
int index = 0;

const txt =
    "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Ut id urna pretium ante tristique hendrerit. Morbi id imperdiet urna. Quisque sit amet nisi vel magna imperdiet sodales sit amet at magna. Donec a quam eu augue ornare vehicula quis cursus felis. Praesent ullamcorper magna venenatis sodales blandit. Sed pulvinar mi dolor. Nunc a consequat tortor, id feugiat nisl. Praesent pulvinar, tortor ac cursus volutpat, enim ipsum molestie nisl, faucibus pharetra turpis massa vitae leo. In ullamcorper, justo sit amet luctus sagittis, nisl metus tristique orci, fringilla viverra felis diam nec nisl. Donec suscipit pellentesque eleifend. Vivamus leo dui, finibus quis nunc a, ultrices viverra risus. Maecenas ut viverra enim. Aenean aliquet nisi eu sollicitudin vulputate. In rhoncus felis augue. In hac habitasse platea dictumst. Cras et fermentum urna";

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Image.network(
                    urls[index],
                    height: 400,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned.fill(
                    child: Center(
                      child: Text(
                        "Places To Visit In 2026",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 40,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 10,
                    bottom: -30,
                    left: 10,
                    child: Center(
                      child: Icon(Icons.favorite, color: Colors.red, size: 60),
                    ),
                  ),
                  Positioned(
                    right: 10,
                    bottom: 10,
                    child: Center(
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            index++;
                            index = index % 4;
                          });
                        },
                        child: Icon(Icons.next_plan),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    left: 10,
                    child: Center(
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            index != 0 ? index-- : index;
                          });
                        },
                        child: Icon(Icons.back_hand),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Katora lake",
                          style: TextStyle(color: Colors.black, fontSize: 30),
                        ),
                        Text(
                          "Kumrat valley",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.star, color: Colors.amberAccent, size: 25),
                        Text(
                          "4.5",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 25,
                            fontWeight: FontWeight(200),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.call, color: Colors.blue, size: 40),
                        Text(
                          "Call",
                          style: TextStyle(color: Colors.blue, fontSize: 20),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.route, color: Colors.blue, size: 40),
                        Text(
                          "Route",
                          style: TextStyle(color: Colors.blue, fontSize: 20),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.share, color: Colors.blue, size: 40),
                        Text(
                          "Share",
                          style: TextStyle(color: Colors.blue, fontSize: 20),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  txt,
                  style: TextStyle(color: Colors.black, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
