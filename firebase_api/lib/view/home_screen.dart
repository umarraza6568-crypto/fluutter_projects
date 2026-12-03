import 'package:firebase_api/controller/student_controller.dart';
import 'package:firebase_api/view/add_student.dart';
import 'package:firebase_api/view/edit_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int? hoverIndex;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<StudentController>().getStudents();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<StudentController>();

    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.vertical(
            bottom: Radius.circular(30),
          ),
        ),
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text(
          "Student Management System",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add),
        label: const Text("Add Student"),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddStudent()),
          );

          controller.getStudents();
        },
      ),

      body: Builder(
        builder: (_) {
          if (controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.student.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.people_outline, size: 90, color: Colors.grey),
                  SizedBox(height: 15),
                  Text(
                    "No Students Found",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(15),
            child: ListView.builder(
              itemCount: controller.student.length,
              itemBuilder: (context, index) {
                final student = controller.student[index];

                return MouseRegion(
                  onEnter: (_) {
                    setState(() {
                      hoverIndex = index;
                    });
                  },
                  onExit: (_) {
                    setState(() {
                      hoverIndex = null;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    margin: const EdgeInsets.only(bottom: 15),
                    transform: Matrix4.identity()
                      ..scale(hoverIndex == index ? 1.02 : 1.0),
                    child: Card(
                      elevation: hoverIndex == index ? 12 : 4,
                      color: hoverIndex == index
                          ? Colors.blue.shade50
                          : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: hoverIndex == index
                              ? Colors.blue
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(15),

                        leading: CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.blue,
                          child: Text(
                            student.name[0].toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        title: Text(
                          student.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.email,
                                    size: 16,
                                    color: Colors.grey,
                                  ),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: Text(
                                      student.email,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 8),

                              Row(
                                children: [
                                  const Icon(
                                    Icons.school,
                                    size: 16,
                                    color: Colors.blue,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(student.course),
                                ],
                              ),
                            ],
                          ),
                        ),

                        trailing: SizedBox(
                          width: 50,
                          child: Row(
                            children: [
                              Expanded(
                                child: IconButton(
                                  icon: Icon(
                                    Icons.edit,
                                    color: hoverIndex == index
                                        ? Colors.orange
                                        : Colors.grey,
                                  ),
                                  onPressed: () async {
                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            EditScreen(student: student),
                                      ),
                                    );

                                    controller.getStudents();
                                  },
                                ),
                              ),

                              Expanded(
                                child: IconButton(
                                  icon: Icon(
                                    Icons.delete,
                                    color: hoverIndex == index
                                        ? Colors.red
                                        : Colors.grey,
                                  ),
                                  onPressed: () async {
                                    bool? confirm = await showDialog(
                                      context: context,
                                      builder: (_) => AlertDialog(
                                        title: const Text("Delete Student"),
                                        content: const Text(
                                          "Are you sure you want to delete this student?",
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context, false),
                                            child: const Text("Cancel"),
                                          ),
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.red,
                                            ),
                                            onPressed: () =>
                                                Navigator.pop(context, true),
                                            child: const Text("Delete"),
                                          ),
                                        ],
                                      ),
                                    );

                                    if (confirm == true) {
                                      await controller.deleteStudent(
                                        student.id,
                                      );
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        // trailing: SizedBox(
                        //   width: 90,
                        //   child: Row(
                        //     children: [
                        //       IconButton(
                        //         icon: Icon(
                        //           Icons.edit,
                        //           color: hoverIndex == index
                        //               ? Colors.orange
                        //               : Colors.grey,
                        //         ),
                        //         onPressed: () async {
                        //           await Navigator.push(
                        //             context,
                        //             MaterialPageRoute(
                        //               builder: (_) =>
                        //                   EditScreen(student: student),
                        //             ),
                        //           );

                        //           controller.getStudents();
                        //         },
                        //       ),

                        //       IconButton(
                        //         icon: Icon(
                        //           Icons.delete,
                        //           color: hoverIndex == index
                        //               ? Colors.red
                        //               : Colors.grey,
                        //         ),
                        //         onPressed: () async {
                        //           bool? confirm = await showDialog(
                        //             context: context,
                        //             builder: (_) => AlertDialog(
                        //               title: const Text("Delete Student"),
                        //               content: const Text(
                        //                 "Are you sure you want to delete this student?",
                        //               ),
                        //               actions: [
                        //                 TextButton(
                        //                   onPressed: () =>
                        //                       Navigator.pop(context, false),
                        //                   child: const Text("Cancel"),
                        //                 ),
                        //                 ElevatedButton(
                        //                   style: ElevatedButton.styleFrom(
                        //                     backgroundColor: Colors.red,
                        //                   ),
                        //                   onPressed: () =>
                        //                       Navigator.pop(context, true),
                        //                   child: const Text("Delete"),
                        //                 ),
                        //               ],
                        //             ),
                        //           );

                        //           if (confirm == true) {
                        //             await controller.deleteStudent(
                        //               student.id,
                        //             );
                        //           }
                        //         },
                        //       ),
                        //     ],
                        //   ),
                        // ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
