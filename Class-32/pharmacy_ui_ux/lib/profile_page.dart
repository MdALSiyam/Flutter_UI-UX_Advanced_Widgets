import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        SizedBox(height: 10),
        Center(
          child: CircleAvatar(
            radius: 50,
            backgroundColor: Colors.teal,
            child: Icon(Icons.health_and_safety, size: 54, color: Colors.white),
          ),
        ),
        SizedBox(height: 12),
        Center(
          child: Text(
            'Md. Abdul Latif (Siyam)',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        Center(
          child: Text(
            'Registered Pharmacist • CarePlus Pharmacy',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ),
        SizedBox(height: 20),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.badge, color: Colors.teal),
                title: Text('Registration & License'),
                subtitle: Text('REG-PH-884210 • DGDA-PH-482910'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.school, color: Colors.teal),
                title: Text('Qualification'),
                subtitle: Text('B.Sc. (Honours) • Certified Pharmacist'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.storefront, color: Colors.teal),
                title: Text('Branch & Location'),
                subtitle: Text('Dhaka Cantonment, Dhaka'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.schedule, color: Colors.teal),
                title: Text('Duty Shift'),
                subtitle: Text('Sat–Thu • 09:00 AM – 06:00 PM'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.email, color: Colors.teal),
                title: Text('Email'),
                subtitle: Text('siyam.dev@gmail.com'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.phone, color: Colors.teal),
                title: Text('Phone'),
                subtitle: Text('+880 1234-567890'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
