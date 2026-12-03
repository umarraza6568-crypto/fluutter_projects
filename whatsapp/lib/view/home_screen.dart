import 'package:flutter/material.dart';
//import 'package:google_fonts/google_fonts.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          title: Text("WhattsApp", style: TextStyle(color: Colors.white)),
          actions: [
            Icon(Icons.search, color: Colors.white),
            SizedBox(width: 10),
            PopupMenuButton(
              icon: Icon(Icons.more_horiz_outlined, color: Colors.white),
              itemBuilder: (context) => [
                PopupMenuItem(value: 1, child: Text("New Group")),
                PopupMenuItem(value: 1, child: Text("Starred Message")),
                PopupMenuItem(value: 1, child: Text("Log Out")),
              ],
            ),
            SizedBox(width: 10),
          ],
          bottom: TabBar(
            tabs: [
              Tab(child: Icon(Icons.camera_alt, color: Colors.white)),
              Tab(child: Icon(Icons.message, color: Colors.white)),
              Tab(child: Icon(Icons.call, color: Colors.white)),
              Tab(child: Icon(Icons.cabin, color: Colors.white)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Text("camera"),
            ListView.builder(
              itemCount: 2,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(
                      index % 2 == 0
                          ? 'https://images.unsplash.com/photo-1564993719576-7b00be6317cd?q=80&w=1169&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'
                          : 'https://images.unsplash.com/photo-1784264036440-15dd5cb21ba6?q=80&w=1974&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D ',
                    ),
                  ),
                  title: Text(index % 2 == 0 ? "John Wick" : "Bobby Lee"),
                  subtitle: Text(
                    index % 2 == 0
                        ? "I am Bogeyman I coming for your head "
                        : "Bogeyman is comming Run for your life",
                  ),
                  trailing: Text(index % 2 == 0 ? "3:26" : "3:28"),
                );
              },
            ),
            ListView.builder(
              itemCount: 20,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(
                      'https://images.unsplash.com/photo-1558522195-e1201b090344?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                    ),
                  ),
                  title: Text("Help"),
                  subtitle: Text("Call ended at 3:40 AM"),
                  trailing: Icon(
                    index % 2 == 0 ? Icons.call : Icons.video_call,
                  ),
                );
              },
            ),
            Text("Status"),
          ],
        ),
      ),
    );
  }
}
