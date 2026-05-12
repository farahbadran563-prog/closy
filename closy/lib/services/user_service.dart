import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final FirebaseAuth auth = FirebaseAuth.instance;

  Future<void> saveUserProfile({
    required String name,
    required String birthDate,
    required String gender,
  }) async {
    final user = auth.currentUser;

    if (user == null) {
      throw "No user logged in";
    }

    await firestore.collection("users").doc(user.uid).set({
      "uid": user.uid,
      "email": user.email,
      "name": name,
      "birthDate": birthDate,
      "gender": gender,
      "createdAt": Timestamp.now(),
    });
  }
}