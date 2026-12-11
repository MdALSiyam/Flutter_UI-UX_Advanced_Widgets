import 'package:flutter/material.dart';

class MedicineItem {
  final String name;
  final String generic;
  final String price;
  final String stock;

  const MedicineItem({
    required this.name,
    required this.generic,
    required this.price,
    required this.stock,
  });
}

class MedicinesPage extends StatelessWidget {
  const MedicinesPage({super.key});

  static const List<MedicineItem> tablets = [
    MedicineItem(
      name: 'Napa Extra 500mg/65mg',
      generic: 'Paracetamol + Caffeine',
      price: '৳25 / strip',
      stock: 'In Stock (140 strips)',
    ),
    MedicineItem(
      name: 'Azithrocin 500mg',
      generic: 'Azithromycin',
      price: '৳210 / strip',
      stock: 'In Stock (48 strips)',
    ),
    MedicineItem(
      name: 'Sergel 20mg',
      generic: 'Esomeprazole',
      price: '৳70 / strip',
      stock: 'In Stock (95 strips)',
    ),
    MedicineItem(
      name: 'Monas 10mg',
      generic: 'Montelukast',
      price: '৳180 / strip',
      stock: 'Low Stock (12 strips)',
    ),
  ];

  static const List<MedicineItem> syrups = [
    MedicineItem(
      name: 'Napa Syrup 60ml',
      generic: 'Paracetamol Suspension',
      price: '৳35 / bottle',
      stock: 'In Stock (64 bottles)',
    ),
    MedicineItem(
      name: 'Tusca Plus 100ml',
      generic: 'Dextromethorphan + Phenylephrine',
      price: '৳95 / bottle',
      stock: 'In Stock (32 bottles)',
    ),
    MedicineItem(
      name: 'Alacot 200ml',
      generic: 'Magnesium Hydroxide + Simethicone',
      price: '৳110 / bottle',
      stock: 'Low Stock (9 bottles)',
    ),
  ];

  static const List<MedicineItem> firstAid = [
    MedicineItem(
      name: 'Savlon Antiseptic Liquid 100ml',
      generic: 'Chlorhexidine + Cetrimide',
      price: '৳65 / bottle',
      stock: 'In Stock (40 bottles)',
    ),
    MedicineItem(
      name: 'Sterile Gauze Bandage',
      generic: 'Cotton Surgical Dressing',
      price: '৳20 / pack',
      stock: 'In Stock (85 packs)',
    ),
    MedicineItem(
      name: 'Digital Clinical Thermometer',
      generic: 'Medical Temperature Device',
      price: '৳280 / unit',
      stock: 'In Stock (18 units)',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Material(
            color: Colors.teal,
            child: const TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Colors.white,
              tabs: [
                Tab(text: 'Tablets'),
                Tab(text: 'Syrups'),
                Tab(text: 'First Aid'),
              ],
            ),
          ),
          const Expanded(
            child: TabBarView(
              children: [
                MedicineListTab(items: tablets, icon: Icons.medication),
                MedicineListTab(items: syrups, icon: Icons.vaccines),
                MedicineListTab(items: firstAid, icon: Icons.medical_services),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MedicineListTab extends StatelessWidget {
  final List<MedicineItem> items;
  final IconData icon;

  const MedicineListTab({super.key, required this.items, required this.icon});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.teal.withValues(alpha: 0.15),
              child: Icon(icon, color: Colors.teal),
            ),
            title: Text(
              item.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${item.generic}\n${item.stock}'),
            isThreeLine: true,
            trailing: Text(
              item.price,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.teal,
                fontSize: 15,
              ),
            ),
          ),
        );
      },
    );
  }
}
