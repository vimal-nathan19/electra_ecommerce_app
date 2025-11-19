import 'package:electra/widgets/notifier.dart';
import 'package:electra/widgets/text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:get/get.dart';

AppBar buildHomeAppBar(AdvancedDrawerController controller) {
  return AppBar(
    backgroundColor: const Color(0xff3e82ff),
    title: const Text(
      "Electra",
      style: TextStyle(fontSize: 25, color: Colors.white),
    ),
    centerTitle: true,
    leading: IconButton(
      onPressed: () {
        controller.showDrawer();
      },
      icon: ValueListenableBuilder<bool>(
        valueListenable: changeIcon,
        builder: (context, value, child) {
          return Icon(
            value ? Icons.menu : Icons.close,
            color: Colors.white,
            size: 25,
          );
        },
      ),
    ),
    actions: [
      IconButton(
        onPressed: () => Get.to(SearchField()),
        icon: Icon(Icons.search, color: Colors.white, size: 25),
      ),
      // IconButton(
      //   onPressed: () => Get.to(CartScreen()),
      //   icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 25),
      // ),
    ],
  );
}
