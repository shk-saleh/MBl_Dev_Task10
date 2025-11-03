import 'package:flutter/material.dart';
import 'package:mbl_dev_lab_10/data/notifier.dart';
import 'package:mbl_dev_lab_10/views/pages/grid.dart';
import 'package:mbl_dev_lab_10/views/pages/list.dart';
import 'package:mbl_dev_lab_10/views/pages/stack.dart';
import 'package:mbl_dev_lab_10/views/widgets/bottom_navigation.dart';


List<Widget> pages = [
  ListPage(),
  GridPage(),
  StackPage()
];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(valueListenable: pageNotifier, builder: (context, value, child) {
      return Scaffold(
          appBar: AppBar(title: Text("FoodPanda", style: TextStyle(color: Colors.black),)),
          body: pages.elementAt(pageNotifier.value),
          bottomNavigationBar: BottomNavigation()
      );
    },);
  }
}
