import 'package:flutter/material.dart';
import 'cart_page.dart';

class ProductDetails extends StatelessWidget {
  final Map<String, dynamic> product;

  ProductDetails({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text(product["name"])),
        body: Column(
            children: [
        Image.asset(product["image"], height: 250),
        const SizedBox(height: 20),
        Text(product["name"],
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text(product["price"],
            style: const TextStyle(fontSize: 20, color: Colors.pinkAccent)),
        const SizedBox(height: 20),
        ElevatedButton.icon(
        onPressed: () { CartPage.cartItems.add(product);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("تمت الإضافة إلى السلة")),
        );
        },
          icon: const Icon(Icons.shopping_cart),
          label: const Text("إضافة للسلة"),
        ),
            ],
        ),
    );
  }
}