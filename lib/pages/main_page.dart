import 'package:flutter/material.dart';
import 'home_page.dart';
import 'products_page.dart';
import 'search_page.dart';
import 'account_page.dart';
import 'settings_page.dart';
import 'cart_page.dart';

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}class _MainPageState extends State<MainPage> {
  int index = 0;

  final List<Widget> pages = [
    HomePage(),
    ProductsPage(),
    SearchPage(),
    AccountPage(),
    SettingsPage(),
    CartPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: pages[index],
        bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.pinkAccent,
        unselectedItemColor: Colors.white70,
        currentIndex: index,
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => index = i),
    items: const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),  BottomNavigationBarItem(icon: Icon(Icons.store), label: "المنتجات"),
      BottomNavigationBarItem(icon: Icon(Icons.search), label: "بحث"),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: "حسابي"),
      BottomNavigationBarItem(icon: Icon(Icons.settings), label: "إعدادات"),
      BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "السلة"),
    ],
        ),
    );
  }
}