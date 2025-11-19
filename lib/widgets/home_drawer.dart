import 'package:electra/pages/home/drawer_content.dart';
import 'package:electra/pages/home/home_appbar.dart';
import 'package:electra/pages/home/home_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';

class HomeDrawer extends StatefulWidget {
  const HomeDrawer({super.key});

  @override
  State<HomeDrawer> createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  final _advancedDrawerController = AdvancedDrawerController();

  @override
  void dispose() {
    _advancedDrawerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Color> drawerGradientColors = [const Color(0xff3e82ff), const Color(0xff00bcd4)];

    return AdvancedDrawer(
      controller: _advancedDrawerController,
      animationCurve: Curves.fastOutSlowIn,
      animationDuration: const Duration(milliseconds: 350),
      rtlOpening: false,
      disabledGestures: false,
      backdrop: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.bottomRight,
            transform: const GradientRotation(0.2),
            colors: drawerGradientColors,
          ),
        ),
      ),
      childDecoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      drawer: DrawerContent(controller: _advancedDrawerController),
      child: Scaffold(
        backgroundColor: const Color(0xffF9FAFB),
        appBar: buildHomeAppBar(_advancedDrawerController),
        body: const HomeContent(),
      ),
    );
  }
}
