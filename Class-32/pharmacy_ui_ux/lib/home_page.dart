import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget buildSlide({
    required Color color,
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 96, color: color),
            const SizedBox(height: 20),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),
            const SizedBox(height: 30),
            const Text(
              'Swipe left or right',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageView(
      children: [
        // 1. Welcome
        buildSlide(
          color: Colors.teal,
          icon: Icons.local_pharmacy,
          title: 'Welcome to CarePlus',
          description: 'Daily pharmacy operations, medicine catalog, and stock overview in one place.',
        ),

        // 2. Medicine Catalog
        buildSlide(
          color: Colors.indigo,
          icon: Icons.medication,
          title: 'Medicine Catalog',
          description: 'Browse Tablets, Syrups, and First Aid items with generic name, stock, and price.',
        ),

        // 3. Orders & Prescriptions
        buildSlide(
          color: Colors.blue,
          icon: Icons.receipt_long,
          title: 'Orders & Prescriptions',
          description: 'Track customer orders, prescription requests, and delivery statuses smoothly.',
        ),

        // 4. Stock & Expiry Alerts
        buildSlide(
          color: Colors.orange,
          icon: Icons.warning_amber_rounded,
          title: 'Low Stock & Expiry Alerts',
          description: 'Monitor low-quantity items and upcoming batch expiry dates before shortages happen.',
        ),

        // 5. Pharmacist Desk
        buildSlide(
          color: Colors.green,
          icon: Icons.health_and_safety,
          title: 'Pharmacist Desk',
          description: 'Verify dispenser details, duty shifts, license info, and store contact records.',
        ),
      ],
    );
  }
}
