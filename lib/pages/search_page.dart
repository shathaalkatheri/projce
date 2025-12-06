import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("بحث")),
      body: ListView(
        children: const [
          ListTile(title: Text("روج")),
          ListTile(title: Text("عطر")),
          ListTile(title: Text("كريم")),
        ],
      ),
    );
  }
}