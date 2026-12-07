
import 'package:flutter/material.dart';
import 'package:flutter_project_hospital/route/custom_drawer_page.dart';

class AdmissionsPage extends StatelessWidget {
  const AdmissionsPage({super.key});

  static const Color navy = Color(0xff173B68);

  @override
  Widget build(BuildContext context) {
    final patients = [
      ['Rahim Ahmed', 'Room 201 | Cardiology', 'Admitted'],
      ['Karima Begum', 'Room 105 | Neurology', 'Admitted'],
      ['Hasan Mahmud', 'Room 302 | Orthopedics', 'Discharged'],
      ['Nusrat Jahan', 'Room 110 | Pediatrics', 'Admitted'],
      ['Sakib Hasan', 'Room 205 | Dental', 'Discharged'],
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        title: const Text('Admissions'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      drawer: const CustomDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Patient Admissions',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 6),
          const Text('Manage patient admission records',
              style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 18),
          Row(children: [
            _stat('45', 'Admitted', Colors.blue),
            const SizedBox(width: 10),
            _stat('08', 'Available Beds', Colors.green),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            _stat('12', 'New Admission', Colors.orange),
            const SizedBox(width: 10),
            _stat('25', 'Discharged', Colors.purple),
          ]),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search patient...',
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
          const Text('Admission Records',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...patients.map((p) {
            final admitted = p[2] == 'Admitted';
            return Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: const CircleAvatar(
                  backgroundColor: Color(0xffE4EDF8),
                  child: Icon(Icons.person, color: navy),
                ),
                title: Text(p[0],
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(p[1]),
                trailing: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: (admitted ? Colors.green : Colors.orange).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(p[2], style: TextStyle(
                    color: admitted ? Colors.green : Colors.orange,
                    fontSize: 11,
                  )),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  static Widget _stat(String value, String label, Color color) {
    return Expanded(child: Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.local_hospital, color: color),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(
            fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ]),
    ));
  }
}
