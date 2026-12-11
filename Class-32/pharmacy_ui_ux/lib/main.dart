import 'package:flutter/material.dart';

import 'home_page.dart';
import 'medicines_page.dart';
import 'orders_page.dart';
import 'inventory_page.dart';
import 'profile_page.dart';

void main() {
  runApp(const PharmacyApp());
}

class PharmacyApp extends StatelessWidget {
  const PharmacyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CarePlus Pharmacy',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Currently selected menu index
  int selectedIndex = 0;

  // Page titles
  final List<String> pageTitles = [
    'Home',
    'Medicines',
    'Orders',
    'Inventory',
    'Profile',
  ];

  // Select a page from Drawer
  void selectPageFromDrawer(int index) {
    // Close the Drawer
    Navigator.pop(context);

    // Update selected page
    setState(() {
      selectedIndex = index;
    });
  }

  // Decide which page to show
  Widget getSelectedPage() {
    switch (selectedIndex) {
      case 0:
        return const HomePage();
      case 1:
        return const MedicinesPage();
      case 2:
        return const OrdersPage();
      case 3:
        return const InventoryPage();
      default:
        return const ProfilePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar
      appBar: AppBar(
        title: Text(pageTitles[selectedIndex]),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      // Drawer Menu
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Drawer Header
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.teal),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.local_pharmacy, size: 40, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    'CarePlus Pharmacy',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Home Menu
            ListTile(
              selected: selectedIndex == 0,
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => selectPageFromDrawer(0),
            ),

            // Medicines Menu
            ListTile(
              selected: selectedIndex == 1,
              leading: const Icon(Icons.medication),
              title: const Text('Medicines'),
              onTap: () => selectPageFromDrawer(1),
            ),

            // Orders Menu
            ListTile(
              selected: selectedIndex == 2,
              leading: const Icon(Icons.receipt_long),
              title: const Text('Orders'),
              onTap: () => selectPageFromDrawer(2),
            ),

            // Inventory Menu
            ListTile(
              selected: selectedIndex == 3,
              leading: const Icon(Icons.inventory_2),
              title: const Text('Inventory'),
              onTap: () => selectPageFromDrawer(3),
            ),

            // Profile Menu
            ListTile(
              selected: selectedIndex == 4,
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              onTap: () => selectPageFromDrawer(4),
            ),
          ],
        ),
      ),

      // Main Body
      body: getSelectedPage(),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.medication),
            label: 'Medicines',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2),
            label: 'Inventory',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
