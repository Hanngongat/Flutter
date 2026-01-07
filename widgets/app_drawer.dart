// import 'package:flutter/material.dart';

// class AppDrawer extends StatelessWidget {
//   final Function(String?) onSelectCategory;

//   const AppDrawer({
//     super.key,
//     required this.onSelectCategory,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: Column(
//         children: [
//           // ===== HEADER USER =====
//           UserAccountsDrawerHeader(
//             decoration: const BoxDecoration(
//               color: Colors.deepPurple,
//             ),
//             currentAccountPicture: const CircleAvatar(
//               backgroundImage: NetworkImage(
//                 'assets/images/avatar.png',
//               ),
//             ),
//             accountName: const Text(
//               'Đặng Duy Hân',
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//             accountEmail: const Text('22T1020597@husc.edu.vn'),
//           ),

//           // ===== CATEGORY LIST =====
//           ListTile(
//             leading: const Icon(Icons.all_inbox),
//             title: const Text('Tất cả sản phẩm'),
//             onTap: () {
//               Navigator.pop(context);
//               onSelectCategory(null);
//             },
//           ),

//           const Divider(),

//           ListTile(
//             leading: const Icon(Icons.man),
//             title: const Text('Thời trang nam'),
//             onTap: () {
//               Navigator.pop(context);
//               onSelectCategory("men's clothing");
//             },
//           ),

//           ListTile(
//             leading: const Icon(Icons.woman),
//             title: const Text('Thời trang nữ'),
//             onTap: () {
//               Navigator.pop(context);
//               onSelectCategory("women's clothing");
//             },
//           ),

//           ListTile(
//             leading: const Icon(Icons.devices),
//             title: const Text('Điện tử'),
//             onTap: () {
//               Navigator.pop(context);
//               onSelectCategory('electronics');
//             },
//           ),

//           ListTile(
//             leading: const Icon(Icons.diamond),
//             title: const Text('Trang sức'),
//             onTap: () {
//               Navigator.pop(context);
//               onSelectCategory('jewelery');
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
