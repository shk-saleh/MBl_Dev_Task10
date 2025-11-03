import 'package:flutter/material.dart';
import 'package:mbl_dev_lab_10/data/notifier.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(valueListenable: pageNotifier, builder: (context, selectedPage, child) {
      return BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'List'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_3x3), label: 'Grid'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: 'Stack'),
        ],
        onTap: (value) {
          pageNotifier.value = value;
        },
        currentIndex: selectedPage,
      );
    },);
  }
}