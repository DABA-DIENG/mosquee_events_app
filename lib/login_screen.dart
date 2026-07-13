import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}


class _LoginScreenState extends State<LoginScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool loading = false;


  Future<void> login() async {

    setState(() {
      loading = true;
    });


    try {

      await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );


      if (mounted) {

        Navigator.pop(context);

      }


    } on FirebaseAuthException catch (e) {


      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(
          content: Text(
            e.message ?? "Erreur de connexion",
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
          "Connexion administrateur",
        ),
      ),


      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [


            TextField(

              controller: emailController,

              decoration: const InputDecoration(
                labelText: "Email",
              ),

            ),


            TextField(

              controller: passwordController,

              obscureText: true,

              decoration: const InputDecoration(
                labelText: "Mot de passe",
              ),

            ),


            const SizedBox(height:30),


            ElevatedButton(

              onPressed: loading ? null : login,


              child: loading

                  ? const CircularProgressIndicator()

                  : const Text(
                "Se connecter",
              ),

            )

          ],

        ),

      ),

    );

  }

}