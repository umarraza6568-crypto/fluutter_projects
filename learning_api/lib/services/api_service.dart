import 'package:dio/dio.dart';
import 'package:learning_api/model/user_model.dart';

class ApiService {
  final Dio dio = Dio();

  Future<List<UserModel>> getUser() async {
    try {
      Response response = await dio.get(
        'https://jsonplaceholder.typicode.com/users',
      );
      print("StatusCode: ${response.statusCode}");
      List data = response.data;
      List<UserModel> users = data
          .map((json) => UserModel.fromJson(json))
          .toList();
      return users;
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  Future<UserModel> addUser(UserModel user) async {
    try {
      Response response = await dio.post(
        'https://jsonplaceholder.typicode.com/users',
        data: user.toJson(),
      );

      return UserModel.fromJson(response.data);
    } catch (e) {
      throw Exception("error $e");
    }
  }

  Future<UserModel> updateUser(UserModel user) async {
    try {
      Response response = await dio.put(
        'https://jsonplaceholder.typicode.com/users/${user.id}',
        data: user.toJson(),
      );
      return UserModel.fromJson(response.data);
    } catch (e) {
      throw Exception("error $e");
    }
  }

  Future<void> deleteUser(int id) async {
    try {
      await dio.delete('https://jsonplaceholder.typicode.com/users/$id');
    } catch (e) {
      throw Exception("error $e");
    }
  }
}
