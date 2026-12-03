import 'package:flutter/material.dart';
import 'package:learning_api/controller/user_controller.dart';
import 'package:learning_api/model/user_model.dart';
import 'package:provider/provider.dart';

class NewuserScreen extends StatefulWidget {
  final UserModel? user;
  const NewuserScreen({super.key, this.user});

  @override
  State<NewuserScreen> createState() => _NewuserScreenState();
}

class _NewuserScreenState extends State<NewuserScreen> {
  final nameController = TextEditingController();
  final emaiController = TextEditingController();
  final usernameController = TextEditingController();
  final phoneController = TextEditingController();
  final websiteController = TextEditingController();
  @override
  void initState() {
    super.initState();
    if (widget.user != null) {
      nameController.text = widget.user!.name;
      usernameController.text = widget.user!.username;
      emaiController.text = widget.user!.email;
      phoneController.text = widget.user!.phone;
      websiteController.text = widget.user!.website;
    }
  }

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(title: Text("Add new User "), centerTitle: true),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 30,
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.new_label_outlined),
                  hintText: "Enter Your Name",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),
              TextFormField(
                controller: usernameController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.new_label_outlined),
                  hintText: "Enter Your userName",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),
              TextFormField(
                controller: emaiController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.mail),
                  hintText: "Enter Your email",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),
              TextFormField(
                controller: phoneController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.phone),
                  hintText: "Enter Your Phone",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),
              TextFormField(
                controller: websiteController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.circle),
                  hintText: "Enter Your Website",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),
              FilledButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(Colors.lightBlue),
                ),
                onPressed: () async {
                  UserModel user = UserModel(
                    id: widget.user?.id ?? 11,
                    name: nameController.text,
                    username: usernameController.text,
                    email: emaiController.text,
                    phone: phoneController.text,
                    website: websiteController.text,
                  );
                  if (widget.user == null) {
                    await context.read<UserController>().addUser(user);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("user add Succesfully")),
                    );
                  } else {
                    await context.read<UserController>().updateUser(user);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Updated succefully")),
                    );
                  }
                },
                child: Text("save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
