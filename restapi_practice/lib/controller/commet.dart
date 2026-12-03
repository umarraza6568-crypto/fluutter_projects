import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:restapi_practice/model/comment.dart';
import 'package:http/http.dart'as http;

class CommetController extends ChangeNotifier {
  List<Comment> comment = [];
  bool isLoading = false;

  Future<void> getComment() async {
    isLoading = true;
    notifyListeners();
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/comments'),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      comment = data.map((json) => Comment.fromJson(json)).toList();
    }
    isLoading = false;
    notifyListeners();
  }
}
