import 'package:flutter/material.dart';

class CartPage extends StatelessWidget {
  static List<Map<String, dynamic>> cartItems = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("السلة")),
      body: cartItems.isEmpty
          ? const Center(child: Text("السلة فارغة", style: TextStyle(fontSize: 22)))
          : ListView.builder(
        itemCount: cartItems.length,
        itemBuilder: (context, i) {
          return ListTile(
            leading: Image.asset(cartItems[i]["image"]),
            title: Text(cartItems[i]["name"]),
            subtitle: Text(cartItems[i]["price"]),
          );
        },
      ),
    );
  }
}