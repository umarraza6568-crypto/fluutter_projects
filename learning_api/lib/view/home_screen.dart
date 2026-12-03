import 'package:flutter/material.dart';
import 'package:learning_api/controller/user_controller.dart';
import 'package:learning_api/view/newuser_screen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<UserController>().getUser();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserController>();
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("User Data")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => NewuserScreen()),
          );
        },
        child: Icon(Icons.forward),
      ),
      body: Builder(
        builder: (_) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(child: Text(provider.error!));
          }

          return ListView.builder(
            itemCount: provider.users.length,
            itemBuilder: (context, index) {
              final user = provider.users[index];
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () async {
                          await context.read<UserController>().deleteUser(
                            user.id,
                          );
                        },
                        icon: Icon(Icons.delete),
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NewuserScreen(user: user),
                            ),
                          );
                        },
                        icon: Icon(Icons.edit),
                      ),
                    ],
                  ),
                  leading: CircleAvatar(child: Text(user.id.toString())),
                  title: Text(user.name),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.username),
                      Text(user.email),
                      Text(user.phone),
                      Text(user.website),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
