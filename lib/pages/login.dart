import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:untitled2/pages/home.dart';

class Login extends StatefulWidget {

  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
final TextEditingController passwordController = TextEditingController();
  Future<void> login() async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(" Logedin successfully")),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: ${e.message}")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Unexpected error: $e")),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(body:
        Column(children: [
        Text("Login"),
        SizedBox(height: 10,),Row(children: [
          Text("Account"), SizedBox(width:200 ,height: 20,
            child: TextField(controller:emailController ,),)]),
        Row(children: [
          Text("Password"), SizedBox(width:200 ,height: 20,
            child: TextField(controller: passwordController,obscureText: true),)]),
          ElevatedButton(onPressed: login

          , child: Text("Login"))
    ]));
  }
}
