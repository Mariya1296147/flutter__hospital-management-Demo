
import 'package:flutter/material.dart';
import 'package:flutter_project_hospital/route/custom_drawer_page.dart';

class PharmacyPage extends StatelessWidget {
  const PharmacyPage({super.key});

  static const Color navy = Color(0xff173B68);

  @override
  Widget build(BuildContext context) {
    final medicines = [
      ['Napa 500mg', 'Tablet | Stock: 120', 'Available'],
      ['Seclo 20mg', 'Capsule | Stock: 80', 'Available'],
      ['Napa Extra', 'Tablet | Stock: 10', 'Low Stock'],
      ['Vitamin C', 'Tablet | Stock: 150', 'Available'],
      ['Antibiotic', 'Capsule | Stock: 05', 'Low Stock'],
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        title: const Text('Pharmacy'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      drawer: const CustomDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Pharmacy Management',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 6),
          const Text('Manage medicines and inventory',
              style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [
              _stat('250', 'Total Medicines', Icons.medication, Colors.blue),
              _stat('180', 'Available Stock', Icons.inventory, Colors.green),
              _stat('35', 'Low Stock', Icons.warning, Colors.orange),
              _stat('45', 'Orders Today', Icons.shopping_cart, Colors.purple),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search medicine...',
              prefixIcon: const Icon(Icons.search, color: navy),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text('Medicine Inventory',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...medicines.map((m) {
            final available = m[2] == 'Available';
            return Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xffE4EDF8),
                  child: Icon(Icons.medication, color: navy),
                ),
                title: Text(m[0], style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(m[1]),
                trailing: Text(m[2], style: TextStyle(
                  color: available ? Colors.green : Colors.orange,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                )),
              ),
            );
          }),
        ],
      ),
    );
  }

  static Widget _stat(String value, String title, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, color: color, size: 25),
            const SizedBox(height: 7),
            Text(value, style: const TextStyle(
                color: navy, fontSize: 21, fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ]),
    );
  }
}
