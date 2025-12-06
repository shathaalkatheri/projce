import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("حسابي")),
        body: const Center(
        child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        Icon(Icons.person, size: 100),
    SizedBox(height: 15),Text("Shatha", style: TextStyle(fontSize: 22)),
          Text("Beauty App User"),
        ],
        ),
        ),
    );
  }
}