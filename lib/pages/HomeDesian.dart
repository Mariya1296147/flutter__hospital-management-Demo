
import 'package:flutter/material.dart';

class HospitalHomeDesign extends StatelessWidget {
  const HospitalHomeDesign({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xffF4F7FC),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome Back!',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xff173B70),
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Hospital Management Dashboard',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // Welcome Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff1565C0),
                    Color(0xff42A5F5),
                  ],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.local_hospital,
                    color: Colors.white,
                    size: 45,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Your Health, Our Priority',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Manage hospital services easily and efficiently.',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Hospital Overview',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // Statistics Cards
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.35,
              children: const [
                _DashboardCard(
                  title: 'Patients',
                  number: '250',
                  icon: Icons.people,
                  color: Colors.blue,
                ),
                _DashboardCard(
                  title: 'Doctors',
                  number: '35',
                  icon: Icons.medical_services,
                  color: Colors.green,
                ),
                _DashboardCard(
                  title: 'Appointments',
                  number: '120',
                  icon: Icons.calendar_month,
                  color: Colors.orange,
                ),
                _DashboardCard(
                  title: 'Beds Available',
                  number: '45',
                  icon: Icons.bed,
                  color: Colors.purple,
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'Quick Services',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const _ServiceItem(
              icon: Icons.person_add,
              title: 'Add New Patient',
              color: Colors.blue,
            ),
            const _ServiceItem(
              icon: Icons.calendar_today,
              title: 'Book Appointment',
              color: Colors.green,
            ),
            const _ServiceItem(
              icon: Icons.receipt_long,
              title: 'View Billing',
              color: Colors.orange,
            ),
            const _ServiceItem(
              icon: Icons.science,
              title: 'Laboratory Reports',
              color: Colors.purple,
            ),
          ],
        ),
      ),
    );
  }
}

// Dashboard Card
class _DashboardCard extends StatelessWidget {
  final String title;
  final String number;
  final IconData icon;
  final Color color;

  const _DashboardCard({
    required this.title,
    required this.number,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.12),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Icon(icon, color: color, size: 30),
          Text(
            number,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// Quick Service Item
class _ServiceItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const _ServiceItem({
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
