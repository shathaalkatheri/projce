import 'package:flutter/material.dart';
import 'product_details.dart';

class ProductsPage extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {"name": "روج فخم", "price": "30 ريال", "image": "assets/images/lip1.jpg"},
    {"name": "عطر نسائي", "price": "85 ريال", "image": "assets/images/perfume1.jpg"},
    {"name": "كريم مرطب", "price": "40 ريال", "image": "assets/images/cream1.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("المنتجات")),
    body: ListView.builder(
    itemCount: products.length,
    itemBuilder: (context, i) {
    return ListTile(
    leading: Image.asset(products[i]["image"]),
    title: Text(products[i]["name"]),
    subtitle: Text(products[i]["price"]),
    onTap: () {
    Navigator.push(  context,
      MaterialPageRoute(
        builder: (_) => ProductDetails(product: products[i]),
      ),
    );
    },
    );
    },
    ),
    );
  }
}