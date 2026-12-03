import 'package:flutter/material.dart';
import 'package:learning_api/model/user_model.dart';
import 'package:learning_api/services/api_service.dart';

class UserController extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<UserModel> users = [];
  bool isLoading = false;
  String? error;
  Future<void> getUser() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      users = await _apiService.getUser();
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> addUser(UserModel user) async {
    try {
      UserModel newUser = await _apiService.addUser(user);
      users.add(newUser);
      notifyListeners();
    } catch (e) {
      error = e.toString();
    }
  }

  Future<void> updateUser(UserModel user) async {
    try {
      final UserModel updatedUser = await _apiService.updateUser(user);
      int index = users.indexWhere((u) => u.id == updatedUser.id);
      if (index != -1) {
        users[index] = updatedUser;
      }
      notifyListeners();
    } catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }

  Future<void>  deleteUser(int id)  async{
    try{
      await _apiService.deleteUser(id);
      users.removeWhere((user)=> user.id == id);
      notifyListeners();
    }
    catch(e)
    {
      error = e.toString();
      notifyListeners();
    }
  }
}
