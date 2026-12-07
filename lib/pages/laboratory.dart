
import 'package:flutter/material.dart';
import 'package:flutter_project_hospital/route/custom_drawer_page.dart';

class LaboratoryPage extends StatelessWidget {
  const LaboratoryPage({super.key});

  static const Color navy = Color(0xff173B68);

  @override
  Widget build(BuildContext context) {
    final tests = [
      ['Blood Test', 'Rahim Ahmed', 'Completed'],
      ['Urine Test', 'Karima Begum', 'Pending'],
      ['X-Ray', 'Hasan Mahmud', 'Completed'],
      ['ECG Test', 'Nusrat Jahan', 'Pending'],
      ['MRI Scan', 'Sakib Hasan', 'Completed'],
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        title: const Text('Laboratory'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      drawer: const CustomDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Laboratory Management',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 6),
          const Text('Manage laboratory tests and reports',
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
              _stat('120', 'Total Tests', Icons.science, Colors.blue),
              _stat('25', 'Pending', Icons.pending_actions, Colors.orange),
              _stat('85', 'Completed', Icons.check_circle, Colors.green),
              _stat('10', 'Test Types', Icons.biotech, Colors.purple),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search laboratory test...',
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
          const Text('Recent Test Records',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...tests.map((t) {
            final done = t[2] == 'Completed';
            return Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xffE4EDF8),
                  child: Icon(Icons.biotech, color: navy),
                ),
                title: Text(t[0], style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Patient: ${t[1]}'),
                trailing: Text(t[2], style: TextStyle(
                  color: done ? Colors.green : Colors.orange,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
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
