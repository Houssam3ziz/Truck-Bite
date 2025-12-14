import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../favorite/favorites_screen.dart';
import 'profile_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<ProfileProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("الملف الشخصي", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xff1e4262),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة البروفايل
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage(profile.userImage),
              ),
            ),
            const SizedBox(height: 12),

            // اسم المستخدم والبريد الإلكتروني
            Center(
              child: Text(
                profile.username,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.black87,
                ),
              ),
            ),
            Center(
              child: Text(
                profile.email,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 24),

            // القائمة
            const Divider(color: Colors.grey, thickness: 1),
            ListTile(
              leading: const Icon(Icons.favorite, color: Color(0xff1e4262)),
              title: const Text("المفضلة", style: TextStyle(fontSize: 16)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FavoritesScreen(),
                  ),
                );

              },
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Color(0xff1e4262)),
              title: const Text("الاعدادات", style: TextStyle(fontSize: 16)),
              onTap: () {
                // إضافة عملية الـ Tap هنا
              },
            ),
          ],
        ),
      ),
    );
  }
}
