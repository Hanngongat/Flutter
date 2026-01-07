import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final Function(String?) onSelect;

  const AppDrawer({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 92, 173, 240),
            ),

            currentAccountPicture: const CircleAvatar(
              backgroundImage: AssetImage('assets/images/avatar.png'),
            ),
            accountName: const Text('Đặng Duy Hân'),
            accountEmail: const Text('22T1020597@husc.edu.vn'),
            onDetailsPressed: () {
              Navigator.pushNamed(context, '/profile');
            },
          ),

          ListTile(
            leading: const Icon(Icons.all_inbox),
            title: const Text('Tất cả'),
            onTap: () {
              onSelect(null);
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: const Icon(Icons.devices),
            title: const Text('Điện tử'),
            onTap: () {
              onSelect('electronics');
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: const Icon(Icons.male),
            title: const Text('Thời trang nam'),
            onTap: () {
              onSelect("men's clothing");
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: const Icon(Icons.female),
            title: const Text('Thời trang nữ'),
            onTap: () {
              onSelect("women's clothing");
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: const Icon(Icons.diamond),
            title: const Text('Trang sức'),
            onTap: () {
              onSelect('jewelery');
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
