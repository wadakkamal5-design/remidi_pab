import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class RegisterScreen
    extends StatefulWidget {
  const RegisterScreen({
    super.key,
  });

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {

  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final AuthService authService =
      AuthService();

  final FirestoreService
      firestoreService =
      FirestoreService();

  bool loading = false;

  Future<void> register() async {

    try {

      setState(() {
        loading = true;
      });

      final credential =
          await authService.register(
        email:
            emailController.text.trim(),
        password:
            passwordController.text.trim(),
      );

      await firestoreService.saveUser(
        uid: credential.user!.uid,
        name: nameController.text,
        email: emailController.text,
      );
       if (!mounted) return; 
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Register Berhasil",
          ),
        ),
      );

      Navigator.pop(context);
       if (!mounted) return; 
    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Register",
        ),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [

              Image.asset(
                "assets/images/logo.png",
                width: 150,
              ),

              const SizedBox(
                height: 20,
              ),

              TextField(
                controller:
                    nameController,
                decoration:
                    const InputDecoration(
                  labelText: "Nama",
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(
                height: 15,
              ),

              TextField(
                controller:
                    emailController,
                decoration:
                    const InputDecoration(
                  labelText: "Email",
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(
                height: 15,
              ),

              TextField(
                controller:
                    passwordController,
                obscureText: true,
                decoration:
                    const InputDecoration(
                  labelText: "Password",
                  border:
                      OutlineInputBorder(),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed:
                      loading
                          ? null
                          : register,
                  child:
                      loading
                          ? const CircularProgressIndicator()
                          : const Text(
                              "Daftar",
                            ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}