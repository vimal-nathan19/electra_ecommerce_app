import 'package:electra/widgets/notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';

     AppBar buildHomeAppBar(AdvancedDrawerController controller) {
      return AppBar(
        backgroundColor: const Color(0xff3e82ff),
        title: const Text("Electra", style: TextStyle(fontSize: 25, color: Colors.white)),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            controller.showDrawer();
          },
          icon: Icon(changeIcon.value ? Icons.menu : Icons.close, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 25),
          ),
        ],
      );
    }

