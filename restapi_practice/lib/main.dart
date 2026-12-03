import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:restapi_practice/controller/commet.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.watch<CommetController>().getComment();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = CommetController();
    return ChangeNotifierProvider(
      create: (context) => CommetController(),
      child: MaterialApp(
        home: Scaffold(
          appBar: AppBar(title: Text("Comment")),
          body: controller.isLoading
              ? Center(child: CircularProgressIndicator())
              : ListView.builder(
                  itemCount: controller.comment.length,
                  itemBuilder: (context, index) {
                    final co = controller.comment[index];
                    return ListTile(
                      title: Text(co.name),
                      subtitle: Text(co.email),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
