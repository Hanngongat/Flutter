import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

// ignore_for_file: use_build_context_synchronously

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Fake user (sau này đổi API rất dễ)
  final UserModel user = UserModel(
    name: 'Đặng Duy Hân',
    email: '22T1020597@husc.edu.vn',
    avatar: 'assets/images/avatar.png',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),

          CircleAvatar(
            radius: 55,
            backgroundImage: AssetImage(user.avatar),
          ),

          const SizedBox(height: 12),

          Text(
            user.name,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            user.email,
            style: const TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 30),
          const Divider(),

          ListTile(
            leading: const Icon(Icons.shopping_bag),
            title: const Text('Đơn hàng của tôi'),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('Yêu thích'),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Cài đặt'),
            onTap: () {},
          ),

          const Spacer(),

          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text('Đăng xuất'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                // The logout clears shared prefs first; it's safe to use
                // Navigator afterwards because we check `mounted`.
                onPressed: () async {
                  await AuthService.logout();
                  if (!mounted) return;
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/',
                    (route) => false,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
