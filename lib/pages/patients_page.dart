
import 'package:flutter/material.dart';
import 'package:flutter_project_hospital/route/custom_drawer_page.dart';

class PatientsPage extends StatelessWidget {
  const PatientsPage({super.key});

  static const Color primary = Color(0xff173B68);
  static const Color background = Color(0xffF4F7FB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        title: const Text(
          'Patients',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      drawer: CustomDrawer(),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Patient Management',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Manage and monitor hospital patients',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // Patient Statistics
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.6,
              children: [
                _statCard('Total Patients', '150', Icons.people, Colors.blue),
                _statCard('New Patients', '25', Icons.person_add, Colors.green),
                _statCard('Admitted', '45', Icons.local_hospital, Colors.orange),
                _statCard('Discharged', '80', Icons.check_circle, Colors.purple),
              ],
            ),

            const SizedBox(height: 25),

            // Search
            TextField(
              decoration: InputDecoration(
                hintText: 'Search patients...',
                prefixIcon: const Icon(Icons.search, color: primary),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'Patient List',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),

            const SizedBox(height: 12),

            _patientCard(
              name: 'Rahim Ahmed',
              id: 'PAT-1001',
              age: '35',
              gender: 'Male',
              phone: '017XXXXXXXX',
              status: 'Admitted',
              statusColor: Colors.green,
              icon: Icons.male,
            ),

            _patientCard(
              name: 'Karima Begum',
              id: 'PAT-1002',
              age: '28',
              gender: 'Female',
              phone: '018XXXXXXXX',
              status: 'Active',
              statusColor: Colors.blue,
              icon: Icons.female,
            ),

            _patientCard(
              name: 'Hasan Mahmud',
              id: 'PAT-1003',
              age: '42',
              gender: 'Male',
              phone: '019XXXXXXXX',
              status: 'Discharged',
              statusColor: Colors.orange,
              icon: Icons.male,
            ),

            _patientCard(
              name: 'Nusrat Jahan',
              id: 'PAT-1004',
              age: '30',
              gender: 'Female',
              phone: '016XXXXXXXX',
              status: 'Active',
              statusColor: Colors.blue,
              icon: Icons.female,
            ),
          ],
        ),
      ),
    );
  }

  // Statistics Card
  static Widget _statCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 23),
              const Spacer(),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Patient Profile Card
  static Widget _patientCard({
    required String name,
    required String id,
    required String age,
    required String gender,
    required String phone,
    required String status,
    required Color statusColor,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: const Color(0xffE7F0FA),
                child: Icon(icon, color: primary, size: 28),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      id,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const Divider(height: 25),

          Row(
            children: [
              Expanded(
                child: _infoItem(Icons.cake, 'Age', age),
              ),
              Expanded(
                child: _infoItem(Icons.person, 'Gender', gender),
              ),
            ],
          ),

          const SizedBox(height: 12),

          _infoItem(Icons.phone, 'Phone', phone),
        ],
      ),
    );
  }

  static Widget _infoItem(
      IconData icon,
      String title,
      String value,
      ) {
    return Row(
      children: [
        Icon(icon, size: 17, color: Colors.blueGrey),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            '$title: $value',
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}
