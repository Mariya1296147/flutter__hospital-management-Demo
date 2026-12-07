
import 'package:flutter/material.dart';
import 'package:flutter_project_hospital/route/custom_drawer_page.dart';

class AppointmentsPage extends StatelessWidget {
  const AppointmentsPage({super.key});

  static const Color primary = Color(0xff173B68);
  static const Color background = Color(0xffF4F7FB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        title: const Text(
          'Appointments',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),

      drawer: CustomDrawer(),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Header
            const Text(
              'Appointment Management',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Manage and monitor all patient appointments.',
              style: TextStyle(
                fontSize: 13,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 22),

            // Overview Cards
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [

                _summaryCard(
                  'Total Appointments',
                  '120',
                  Icons.calendar_month,
                  Colors.blue,
                ),

                _summaryCard(
                  'Pending',
                  '18',
                  Icons.pending_actions,
                  Colors.orange,
                ),

                _summaryCard(
                  'Confirmed',
                  '82',
                  Icons.check_circle_outline,
                  Colors.green,
                ),

                _summaryCard(
                  'Completed',
                  '20',
                  Icons.task_alt,
                  Colors.purple,
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Appointment List Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Appointment List',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xffE4EEF9),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Today',
                    style: TextStyle(
                      color: primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Search Box
            TextField(
              decoration: InputDecoration(
                hintText: 'Search patient or doctor...',
                prefixIcon: const Icon(
                  Icons.search,
                  color: primary,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.all(14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 18),

            // Appointment Cards
            _appointmentCard(
              patient: 'Rahim Ahmed',
              doctor: 'Dr. Karim',
              department: 'Cardiology',
              date: '07 Dec 2026',
              time: '10:00 AM',
              status: 'Pending',
              color: Colors.orange,
              icon: Icons.person,
            ),

            _appointmentCard(
              patient: 'Karima Begum',
              doctor: 'Dr. Hasan',
              department: 'Medicine',
              date: '07 Dec 2026',
              time: '12:00 PM',
              status: 'Confirmed',
              color: Colors.green,
              icon: Icons.person,
            ),

            _appointmentCard(
              patient: 'Abdul Karim',
              doctor: 'Dr. Rahman',
              department: 'Neurology',
              date: '07 Dec 2026',
              time: '02:00 PM',
              status: 'Completed',
              color: Colors.blue,
              icon: Icons.person,
            ),

            _appointmentCard(
              patient: 'Nusrat Jahan',
              doctor: 'Dr. Sultana',
              department: 'Gynecology',
              date: '08 Dec 2026',
              time: '11:00 AM',
              status: 'Cancelled',
              color: Colors.red,
              icon: Icons.person,
            ),

            const SizedBox(height: 20),

            // Footer
            const Center(
              child: Text(
                'Smart Hospital Management System',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // Summary Card
  static Widget _summaryCard(
      String title,
      String value,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Icon(
            icon,
            color: color,
            size: 27,
          ),

          Text(
            value,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: primary,
            ),
          ),

          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  // Appointment Card
  static Widget _appointmentCard({
    required String patient,
    required String doctor,
    required String department,
    required String date,
    required String time,
    required String status,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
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
        children: [

          // Patient Information
          Row(
            children: [

              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xffEAF2FA),
                child: Icon(
                  icon,
                  color: primary,
                  size: 26,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      patient,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: primary,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      doctor,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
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
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(height: 1),
          ),

          // Department
          Row(
            children: [
              const Icon(
                Icons.medical_services_outlined,
                color: Colors.blueGrey,
                size: 18,
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Text(
                  department,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Date and Time
          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                color: Colors.blueGrey,
                size: 17,
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Text(
                  date,
                  style: const TextStyle(fontSize: 12),
                ),
              ),

              const Icon(
                Icons.access_time,
                color: Colors.blueGrey,
                size: 17,
              ),

              const SizedBox(width: 6),

              Text(
                time,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
