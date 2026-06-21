import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../services/session_service.dart';

import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
  });

  Future<void> logout(BuildContext context) async {
    await AuthService().logout();
    await SessionService.clearSession();

    if (!context.mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return StreamBuilder(
      stream: FirestoreService().getUser(uid),
      builder: (context, snapshot) {
        // 1. Menunggu koneksi/loading data
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        // 2. Validasi apakah data snapshot aman dan dokumennya benar-benar ada di Firestore
        if (!snapshot.hasData || !snapshot.data!.exists || snapshot.data!.data() == null) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.account_circle_outlined, size: 80, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text(
                    "Data profil belum dibuat di Firestore.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.logout),
                    label: const Text("Logout"),
                    onPressed: () => logout(context),
                  ),
                ],
              ),
            ),
          );
        }

        // 3. Jika data aman dan ada, lakukan casting
        final user = snapshot.data!;
        final data = user.data() as Map<String, dynamic>;

        // Menggunakan nilai default (fallback) jika field di Firestore belum lengkap/null
        final profileUrl = data["profile"] ?? "";
        final name = data["name"] ?? "Nama belum diatur";
        final email = data["email"] ?? "Email belum diatur";
        final instagram = data["instagram"] ?? "-";

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 30),
                
                // Pengecekan avatar agar tidak error jika url kosong
                CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: profileUrl.isNotEmpty 
                      ? NetworkImage(profileUrl) 
                      : null,
                  child: profileUrl.isEmpty 
                      ? const Icon(Icons.person, size: 60, color: Colors.white) 
                      : null,
                ),

                const SizedBox(height: 20),

                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(email),

                const SizedBox(height: 10),

                Text("Instagram: $instagram"),

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.logout),
                    label: const Text("Logout"),
                    onPressed: () => logout(context),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}