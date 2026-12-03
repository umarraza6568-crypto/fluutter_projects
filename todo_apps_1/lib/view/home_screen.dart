import 'package:flutter/material.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final TextEditingController txtController = TextEditingController();

  final List<String> tasks = [];

  int selectedIndex = -1;

  @override
  void dispose() {
    txtController.dispose();
    super.dispose();
  }

  void addTask() {
    if (txtController.text.trim().isEmpty) return;

    setState(() {
      tasks.add(txtController.text.trim());
      txtController.clear();
    });
  }

  void updateTask() {
    if (selectedIndex == -1) return;

    if (txtController.text.trim().isEmpty) return;

    setState(() {
      tasks[selectedIndex] = txtController.text.trim();
      txtController.clear();
      selectedIndex = -1;
    });
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);

      if (selectedIndex == index) {
        selectedIndex = -1;
        txtController.clear();
      }
    });
  }

  void editTask(int index) {
    setState(() {
      txtController.text = tasks[index];
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 140, 183, 205),
        title: const Text("Todo App"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: txtController,
              decoration: const InputDecoration(
                label: Text(
                  "Enter Task",
                  style: TextStyle(color: Colors.white),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white, width: 3),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: addTask,
                    icon: const Icon(Icons.add),
                    label: const Text("Add"),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: updateTask,
                    icon: const Icon(Icons.edit),
                    label: const Text("Update"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color.fromARGB(184, 114, 227, 201),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color.fromARGB(255, 0, 9, 15),
                        child: Text(
                          "${index + 1}",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(tasks[index]),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () => editTask(index),
                            icon: const Icon(Icons.edit, color: Colors.blue),
                          ),
                          IconButton(
                            onPressed: () => deleteTask(index),
                            icon: const Icon(Icons.delete, color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
