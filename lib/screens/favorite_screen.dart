import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/firestore_service.dart';

class FavoriteScreen
    extends StatelessWidget {

  const FavoriteScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final FirestoreService
        firestoreService =
        FirestoreService();

    return StreamBuilder<
        QuerySnapshot>(
      stream: firestoreService
          .getFavorites(),
      builder:
          (context, snapshot) {

        if (snapshot.connectionState ==
            ConnectionState.waiting) {

          return const Center(
            child:
                CircularProgressIndicator(),
          );
        }

        if (!snapshot.hasData ||
            snapshot.data!.docs
                .isEmpty) {

          return const Center(
            child: Text(
              "Belum ada favorite",
            ),
          );
        }

        final favorites =
            snapshot.data!.docs;

        return ListView.builder(
          itemCount:
              favorites.length,
          itemBuilder:
              (context, index) {

            final data =
                favorites[index];

            return Card(
              margin:
                  const EdgeInsets.all(
                      10),
              child: ListTile(
                leading: const Icon(
                  Icons.favorite,
                  color: Colors.red,
                ),
                title: Text(
                  data["title"],
                ),
              ),
            );
          },
        );
      },
    );
  }
}