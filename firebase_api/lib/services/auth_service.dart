import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_api/model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  Future<UserCredential> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = credential.user;
      if (user != null) {
        await _firebaseFirestore.collection("users").doc(user.uid).set({
          "uid": user.uid,
          "name": name,
          "email": email,
          "createdAt": FieldValue.serverTimestamp(),
        });
      }
      return credential;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          throw Exception("This email is already registered.");

        case 'weak-password':
          throw Exception("Password is too weak.");

        case 'invalid-email':
          throw Exception("Invalid email address.");

        default:
          throw Exception(e.message ?? "Registration failed.");
      }
    } catch (e) {
      throw Exception("Something went wrong: $e");
    }
  }

  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<List<UserModel>> getUsers() async {
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection("users")
        .get();
    print("Total Documents: ${snapshot.docs.length}");
    return snapshot.docs.map((doc) {
      return UserModel.fromJson(doc.data() as Map<String, dynamic>);
    }).toList();
  }
}
