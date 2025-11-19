import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:electra/widgets/notifier.dart';
import 'package:flutter/material.dart';

class BottomNavigationItems extends StatefulWidget {
  const BottomNavigationItems({super.key});

  @override
  State<BottomNavigationItems> createState() => _BottomNavigationItemsState();
}

class _BottomNavigationItemsState extends State<BottomNavigationItems> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
          valueListenable: changePageNotifier,
          builder: (context, selectedIndex, child) {
            return AnimatedBottomNavigationBar(
              icons: [
                Icons.home_filled,
                Icons.category_rounded,
                Icons.favorite,
                Icons.person,
              ],
              activeIndex: selectedIndex,
              backgroundColor: Colors.grey.shade300,
              activeColor: Color(0xff3e82ff),
              inactiveColor: Color(0xff93a4b3),
              notchSmoothness: NotchSmoothness.verySmoothEdge,
              onTap:
                  (index) => setState(() {
                    selectedIndex = index;
                    changePageNotifier.value = index;
                  }),
            );
          },
        );
  }
}
