import 'package:electra/pages/home/home_sreen.dart';
import 'package:electra/pages/screens/categories_screen.dart';
import 'package:electra/pages/screens/favourite_screen.dart';
import 'package:electra/pages/screens/profile_screen.dart';
import 'package:electra/widgets/bottom%20navigation-item.dart';
import 'package:electra/widgets/notifier.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController pageController = PageController();

  @override
  void initState() {
    super.initState();
    changePageNotifier.addListener(onTapped);
  }

  @override
  void dispose() {
    changePageNotifier.removeListener(onTapped);
    pageController.dispose();
    super.dispose();
  }

  void onTapped() {
    final int newIndex = changePageNotifier.value;
    if (pageController.hasClients && pageController.page?.round() != newIndex) {
      pageController.animateToPage(
        changePageNotifier.value,
        duration: Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    }
  }

  void onPageChanged(int newIndex) {
    if (changePageNotifier.value != newIndex) {
      changePageNotifier.value = newIndex;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          shape: const CircleBorder(),
          backgroundColor: const Color(0xff3e82ff),
          onPressed: () {},
          child: Icon(Icons.shopping_cart, color: Colors.grey.shade400),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
        body: PageView(
          physics: const AlwaysScrollableScrollPhysics(),
          controller: pageController,
          onPageChanged: onPageChanged,
          children: const [
            HomeScreen(),
            CategoriesPage(),
            FavouriteScreen(),
            ProfileScreen(),
          ],
        ),
        bottomNavigationBar: const BottomNavigationItems(),
      ),
    );
  }
}
