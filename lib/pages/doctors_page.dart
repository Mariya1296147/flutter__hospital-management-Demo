
import 'package:flutter/material.dart';
import 'package:flutter_project_hospital/route/custom_drawer_page.dart';

class DoctorsPage extends StatelessWidget {
  const DoctorsPage({super.key});

  static const Color primary = Color(0xff173B68);
  static const Color background = Color(0xffF4F7FB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        title: const Text(
          'Doctors',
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
              'Doctor Management',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Manage hospital doctors and their information.',
              style: TextStyle(
                fontSize: 13,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 22),

            // Statistics
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [

                _statCard(
                  'Total Doctors',
                  '25',
                  Icons.medical_services,
                  Colors.blue,
                ),

                _statCard(
                  'Available',
                  '20',
                  Icons.check_circle,
                  Colors.green,
                ),

                _statCard(
                  'On Leave',
                  '03',
                  Icons.event_busy,
                  Colors.orange,
                ),

                _statCard(
                  'Departments',
                  '08',
                  Icons.business,
                  Colors.purple,
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Search
            const Text(
              'Our Doctors',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              decoration: InputDecoration(
                hintText: 'Search doctor or specialization...',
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

            const SizedBox(height: 20),

            // Department Filter Design
            const Text(
              'Specializations',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _categoryChip('All'),
                  _categoryChip('Cardiology'),
                  _categoryChip('Medicine'),
                  _categoryChip('Neurology'),
                  _categoryChip('Gynecology'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Doctor List
            _doctorCard(
              name: 'Dr. Karim Ahmed',
              specialization: 'Cardiology Specialist',
              department: 'Cardiology',
              qualification: 'MBBS, FCPS',
              experience: '10 Years Experience',
              status: 'Available',
              color: Colors.green,
              icon: Icons.favorite,
            ),

            _doctorCard(
              name: 'Dr. Hasan Rahman',
              specialization: 'Medicine Specialist',
              department: 'Medicine',
              qualification: 'MBBS, MD',
              experience: '8 Years Experience',
              status: 'Available',
              color: Colors.green,
              icon: Icons.medical_services,
            ),

            _doctorCard(
              name: 'Dr. Sultana Begum',
              specialization: 'Gynecology Specialist',
              department: 'Gynecology',
              qualification: 'MBBS, FCPS',
              experience: '12 Years Experience',
              status: 'On Leave',
              color: Colors.orange,
              icon: Icons.health_and_safety,
            ),

            _doctorCard(
              name: 'Dr. Rahman Ali',
              specialization: 'Neurology Specialist',
              department: 'Neurology',
              qualification: 'MBBS, MD',
              experience: '7 Years Experience',
              status: 'Available',
              color: Colors.green,
              icon: Icons.psychology,
            ),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                'Smart Hospital Management System',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(height: 10),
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
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  // Category Chip
  static Widget _categoryChip(String title) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: title == 'All'
            ? primary
            : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: title == 'All'
              ? primary
              : Colors.black12,
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: title == 'All'
              ? Colors.white
              : Colors.black87,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // Doctor Profile Card
  static Widget _doctorCard({
    required String name,
    required String specialization,
    required String department,
    required String qualification,
    required String experience,
    required String status,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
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

          Row(
            children: [

              CircleAvatar(
                radius: 29,
                backgroundColor: const Color(0xffEAF2FA),
                child: Icon(
                  icon,
                  size: 30,
                  color: primary,
                ),
              ),

              const SizedBox(width: 13),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: primary,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      specialization,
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
                  horizontal: 9,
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
                    fontSize: 10,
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

          // Qualification
          _infoRow(
            Icons.school_outlined,
            qualification,
          ),

          const SizedBox(height: 10),

          // Department
          _infoRow(
            Icons.business_outlined,
            department,
          ),

          const SizedBox(height: 10),

          // Experience
          _infoRow(
            Icons.work_history_outlined,
            experience,
          ),

          const SizedBox(height: 15),

          // Action Button Design
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(
                Icons.person_outline,
                size: 18,
              ),
              label: const Text('View Profile'),
              style: OutlinedButton.styleFrom(
                foregroundColor: primary,
                side: const BorderSide(color: primary),
                padding: const EdgeInsets.all(11),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Doctor Information Row
  static Widget _infoRow(
      IconData icon,
      String text,
      ) {
    return Row(
      children: [
        Icon(
          icon,
          color: Colors.blueGrey,
          size: 18,
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Text(
            text,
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
