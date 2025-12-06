import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الإعدادات")),
      body: Column(
        children: const [
          ListTile(
            leading: Icon(Icons.language),
            title: Text("تغيير اللغة"),
          ),
          ListTile(
            leading: Icon(Icons.dark_mode),
            title: Text("الوضع الليلي"),
          ),
        ],
      ),
    );
  }
}