import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class ClothesService {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  final FirebaseStorage storage =
      FirebaseStorage.instance;

  Future<void> addClothes({
   // required File image,
    required String itemName,
    required String category,
    required String color,
  }) async {
    final fileName =
        DateTime.now().millisecondsSinceEpoch.toString();

    final ref = storage.ref().child(
      "clothes/$fileName.jpg",
    );

    //await ref.putFile(image);

   // final imageUrl = await ref.getDownloadURL();

    await firestore.collection("clothes").add({
      "itemName": itemName,
      "category": category,
      "color": color,
      //"imageUrl": imageUrl,
      "createdAt": Timestamp.now(),
    });
  }
}