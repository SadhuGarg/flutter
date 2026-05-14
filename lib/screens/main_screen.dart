import 'package:flutter/material.dart';

import 'dashboard_screen.dart';
import 'take_orders_screen.dart';
import 'prepare_order_screen.dart';
import 'kitchen_operations_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int selectedIndex = 3;

  final List<Widget> pages = const [

    DashboardScreen(),
    TakeOrdersScreen(),
    PrepareOrderScreen(),
    KitchenOperationsScreen(),

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      body: SafeArea(
        child: pages[selectedIndex],
      ),

      bottomNavigationBar: BottomNavigationBar(

        type: BottomNavigationBarType.fixed,

        backgroundColor: Colors.white,

        currentIndex: selectedIndex,

        selectedItemColor: Colors.black,

        unselectedItemColor: Colors.grey,

        elevation: 10,

        onTap: (index) {

          setState(() {

            selectedIndex = index;

          });

        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag),
            label: 'Take Orders',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_outlined),
            activeIcon: Icon(Icons.restaurant),
            label: 'Prepare Order',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.kitchen_outlined),
            activeIcon: Icon(Icons.kitchen),
            label: 'Kitchen',
          ),

        ],
      ),
    );
  }
}