
import 'package:flutter/material.dart';
import 'package:flutter_project_hospital/route/custom_drawer_page.dart';

class DepartmentsPage extends StatelessWidget {
  const DepartmentsPage({super.key});

  static const Color navy = Color(0xff173B68);

  @override
  Widget build(BuildContext context) {
    final departments = [
      ['Cardiology', 'Heart Specialist', Icons.favorite, '08 Doctors'],
      ['Neurology', 'Brain and Nerve', Icons.psychology, '05 Doctors'],
      ['Orthopedics', 'Bone and Joint', Icons.accessibility_new, '04 Doctors'],
      ['Pediatrics', 'Child Care', Icons.child_care, '06 Doctors'],
      ['Dermatology', 'Skin Care', Icons.face, '02 Doctors'],
      ['Dental', 'Dental Care', Icons.medical_services, '03 Doctors'],
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        title: const Text('Departments'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      drawer: const CustomDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Department Management',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 6),
          const Text('Manage hospital departments and doctors',
              style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),
          _statRow('Total Departments', '08', Icons.apartment),
          const SizedBox(height: 20),
          _searchBox(),
          const SizedBox(height: 20),
          const Text('All Departments',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ...departments.map((d) => Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: CircleAvatar(
                backgroundColor: const Color(0xffE4EDF8),
                child: Icon(d[2] as IconData, color: navy),
              ),
              title: Text(d[0] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${d[1]}\n${d[3]}'),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),
          )),
        ],
      ),
    );
  }

  static Widget _statRow(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: navy,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(children: [
        Icon(icon, color: Colors.white, size: 30),
        const SizedBox(width: 15),
        Expanded(child: Text(title,
            style: const TextStyle(color: Colors.white, fontSize: 15))),
        Text(value, style: const TextStyle(
            color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
      ]),
    );
  }

  static Widget _searchBox() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search department...',
        prefixIcon: const Icon(Icons.search, color: navy),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
