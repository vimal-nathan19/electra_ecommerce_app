import 'package:electra/pages/screens/favourite_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../authentication/login_page.dart';
import '../admin/admin_screen.dart';
import '../screens/categories_screen.dart';
import '../screens/profile_screen.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';

class HomeDrawer extends StatelessWidget {
  final AdvancedDrawerController controller;

  const HomeDrawer({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    List<Color> gradient = [const Color(0xff3e82ff), const Color(0xff00bcd4)];

    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.bottomRight,
            colors: gradient,
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.transparent),
              child: CircleAvatar(
                radius: 45,
                backgroundImage: AssetImage("lib/assets/images/Person.png"),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.admin_panel_settings),
              title: const Text('Admin'),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminScreen())),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: controller.hideDrawer,
            ),
            ListTile(
              leading: const Icon(Icons.category),
              title: const Text('Category'),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) =>  CategoriesPage())),
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text('Favourite'),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FavouriteScreen())),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                if (context.mounted) {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
