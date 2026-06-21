import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  // USER

  Future<void> saveUser({
    required String uid,
    required String name,
    required String email,
  }) async {
    await firestore
        .collection("users")
        .doc(uid)
        .set({
      "name": name,
      "email": email,
      "instagram": "@spacenews_user",
      "profile":
          "https://i.pravatar.cc/300",
    });
  }

  Stream<DocumentSnapshot> getUser(
      String uid) {
    return firestore
        .collection("users")
        .doc(uid)
        .snapshots();
  }

  // FAVORITE

  Future<void> addFavorite({
    required int id,
    required String title,
  }) async {
    await firestore
        .collection("favorites")
        .doc(id.toString())
        .set({
      "id": id,
      "title": title,
      "createdAt":
          FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getFavorites() {
    return firestore
        .collection("favorites")
        .orderBy(
          "createdAt",
          descending: true,
        )
        .snapshots();
  }

  Future<void> removeFavorite(
      int id) async {
    await firestore
        .collection("favorites")
        .doc(id.toString())
        .delete();
  }

  Future<bool> isFavorite(
      int id) async {
    final doc = await firestore
        .collection("favorites")
        .doc(id.toString())
        .get();

    return doc.exists;
  }
}