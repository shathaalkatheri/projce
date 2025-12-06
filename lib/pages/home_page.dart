import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'product_details.dart';

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {"name": "روج فخم", "price": "30 ريال", "image": "assets/images/lip1.jpg"},
    {"name": "عطر نسائي", "price": "85 ريال", "image": "assets/images/perfume1.jpg"},
    {"name": "كريم مرطب", "price": "40 ريال", "image": "assets/images/cream1.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
        decoration: darkGradient,
        child: Padding(
        padding: const EdgeInsets.all(16),
    child: Column(
    children: [
    const SizedBox(height: 50),
    const Text("منتجات التجميل", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
    const SizedBox(height: 20),
    Expanded(
    child: GridView.builder(
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    mainAxisExtent: 240,
    ),
    itemCount: products.length,
    itemBuilder: (context, i) {
    return InkWell(
    onTap: () {
    Navigator.push(
    context,
    MaterialPageRoute(
    builder: (_) => ProductDetails(product: products[i]),
    ),
    );
    }, child: Container(
    margin: const EdgeInsets.all(10),
    decoration: BoxDecoration(
    color: Colors.white10,
    borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
    children: [
    ClipRRect(
    borderRadius: BorderRadius.circular(15),
    child: Image.asset(
    products[i]["image"],
    height: 150,
    width: double.infinity,
    fit: BoxFit.cover,
    ),
    ),
    const SizedBox(height: 10),
    Text(products[i]["name"],
    style: const TextStyle(
    fontSize: 18, fontWeight: FontWeight.bold)),
    Text(products[i]["price"],
    style: const TextStyle(color: Colors.pinkAccent)),  ],
    ),
    ),
    );
    },
    ),)
    ],
    ),
        ),
        ),
    );
  }
}