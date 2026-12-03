
import 'package:flutter/material.dart';
import '../model/user_model.dart';

class OutputDisplay extends StatefulWidget {
  final List<UserModel> users;
  const OutputDisplay({super.key, required this.users});

  @override
  State<OutputDisplay> createState() => _OutputDisplayState();
}

class _OutputDisplayState extends State<OutputDisplay> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shadowColor: Colors.tealAccent.shade700,
        elevation: 8,
        centerTitle: true,
        backgroundColor: Colors.teal.shade200,
        title: Text("Display Screen"),
      ),
      backgroundColor: Colors.blueGrey.shade200,
      body: ListView.builder(
        itemCount: widget.users.length,
        itemBuilder: (context, index) {
          final u = widget.users[index];
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              child: ListTile(
                title: Text(u.name),
                subtitle: Text(
                  '${u.email}\n${u.cities}\n${u.gender == Gender.male ? 'Male' : 'Female'}',
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
