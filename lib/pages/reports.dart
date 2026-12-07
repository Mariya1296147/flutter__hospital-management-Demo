
import 'package:flutter/material.dart';
import 'package:flutter_project_hospital/route/custom_drawer_page.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  static const Color navy = Color(0xff173B68);

  @override
  Widget build(BuildContext context) {
    final reports = [
      ['Patient Report', 'Monthly patient information', Icons.people],
      ['Doctor Report', 'Doctor performance summary', Icons.medical_services],
      ['Laboratory Report', 'Laboratory test summary', Icons.biotech],
      ['Billing Report', 'Hospital payment summary', Icons.receipt_long],
      ['Admission Report', 'Patient admission summary', Icons.local_hospital],
      ['Pharmacy Report', 'Medicine inventory summary', Icons.medication],
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),
      appBar: AppBar(
        title: const Text('Reports'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      drawer: const CustomDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Hospital Reports',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
          const SizedBox(height: 6),
          const Text('View hospital activities and reports',
              style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xff173B68), Color(0xff3978B8)],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(Icons.analytics, color: Colors.white, size: 35),
              SizedBox(height: 12),
              Text('Hospital Analytics',
                  style: TextStyle(color: Colors.white, fontSize: 20,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 5),
              Text('Monitor hospital performance and activities',
                  style: TextStyle(color: Colors.white70)),
            ]),
          ),
          const SizedBox(height: 20),
          Row(children: [
            _stat('150', 'Patients', Icons.people),
            const SizedBox(width: 10),
            _stat('25', 'Doctors', Icons.medical_services),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            _stat('120', 'Appointments', Icons.calendar_month),
            const SizedBox(width: 10),
            _stat('45', 'Lab Tests', Icons.biotech),
          ]),
          const SizedBox(height: 22),
          const Text('Available Reports',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...reports.map((r) => Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: CircleAvatar(
                backgroundColor: const Color(0xffE4EDF8),
                child: Icon(r[2] as IconData, color: navy),
              ),
              title: Text(r[0] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(r[1] as String),
              trailing: const Icon(Icons.picture_as_pdf, color: Colors.red),
            ),
          )),
        ],
      ),
    );
  }

  static Widget _stat(String value, String title, IconData icon) {
    return Expanded(child: Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: navy),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(
            fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ]),
    ));
  }
}
