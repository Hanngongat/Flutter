import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';
import 'products_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? category;
  String search = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(
        onSelect: (c) {
          setState(() => category = c);
        },
      ),
      appBar: AppBar(
        title: TextField(
          decoration: InputDecoration(
            hintText: category == null
              ? 'Tìm kiếm sản phẩm...'
              : 'Search in "$category"',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: const Color.fromARGB(235, 224, 242, 241),
            contentPadding: const EdgeInsets.symmetric(vertical: 8.0),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: BorderSide.none,
            ),
          ),
          onChanged: (v) => setState(() => search = v),
        ),
      ),
      body: ProductsPage(
        key: ValueKey(category),
        category: category,
        search: search,
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (i) {
          if (i == 1) Navigator.pushNamed(context, '/cart');
          if (i == 2) Navigator.pushNamed(context, '/profile');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
