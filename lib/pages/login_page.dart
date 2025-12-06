import 'package:flutter/material.dart';
import 'main_page.dart';

class LoginPage extends StatelessWidget {
  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("Login")),
        body: Padding(
        padding: const EdgeInsets.all(20),
    child: Column(
    children: [
    TextField(
    controller: email,
    decoration: const InputDecoration(
    labelText: "Email",
    border: OutlineInputBorder(),
    ),
    ), const SizedBox(height: 15),
      TextField(
        controller: pass,
        obscureText: true,
        decoration: const InputDecoration(
          labelText: "Password",
          border: OutlineInputBorder(),
        ),
      ),
      const SizedBox(height: 20),
      ElevatedButton(
        onPressed: () {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (_) => MainPage()));
        },
        child: const Text("Login"),
      ),
    ],
    ),
        ),
    );
  }
}