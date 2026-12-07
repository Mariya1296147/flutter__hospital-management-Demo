
import 'package:flutter/material.dart';
import 'package:flutter_project_hospital/route/custom_drawer_page.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xff173B68);
    const lightColor = Color(0xffEAF2FA);

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      appBar: AppBar(
        title: const Text(
          'About Hospital',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      drawer: CustomDrawer(),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Hospital Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff173B68),
                    Color(0xff2878B5),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [

                  Container(
                    height: 85,
                    width: 85,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Icon(
                      Icons.local_hospital,
                      size: 55,
                      color: Color(0xff2878B5),
                    ),
                  ),

                  const SizedBox(height: 18),

                  const Text(
                    'SMART HOSPITAL',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Your Health, Our Priority',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Professional Healthcare Services',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // About Us
            _sectionTitle('About Us'),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'Smart Hospital is dedicated to providing '
                    'high-quality healthcare services with experienced '
                    'doctors, skilled medical staff, and modern medical '
                    'facilities. Our goal is to ensure patient safety, '
                    'comfort, and better healthcare management through '
                    'modern technology.',
                textAlign: TextAlign.justify,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.7,
                  color: Colors.black87,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Hospital Statistics
            _sectionTitle('Our Hospital'),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _statCard(
                    Icons.people,
                    '150+',
                    'Patients',
                    Colors.blue,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: _statCard(
                    Icons.medical_services,
                    '25+',
                    'Doctors',
                    Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _statCard(
                    Icons.groups,
                    '40+',
                    'Staff',
                    Colors.orange,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: _statCard(
                    Icons.health_and_safety,
                    '24/7',
                    'Care Support',
                    Colors.purple,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Our Services
            _sectionTitle('Our Services'),

            const SizedBox(height: 12),

            _serviceCard(
              Icons.medical_services,
              'Doctor Consultation',
              'Professional consultation with experienced doctors.',
              Colors.blue,
            ),

            _serviceCard(
              Icons.calendar_month,
              'Appointment Management',
              'Easy and organized doctor appointment booking.',
              Colors.green,
            ),

            _serviceCard(
              Icons.science,
              'Laboratory Services',
              'Reliable diagnostic and laboratory services.',
              Colors.orange,
            ),

            _serviceCard(
              Icons.local_pharmacy,
              'Pharmacy Services',
              'Medicine and pharmacy management services.',
              Colors.purple,
            ),

            _serviceCard(
              Icons.receipt_long,
              'Billing Management',
              'Organized hospital billing and payment services.',
              Colors.teal,
            ),

            const SizedBox(height: 25),

            // Why Choose Us
            _sectionTitle('Why Choose Us?'),

            const SizedBox(height: 12),

            _featureTile(
              Icons.verified,
              'Experienced Medical Team',
              'Skilled doctors and professional healthcare staff.',
            ),

            _featureTile(
              Icons.access_time,
              '24/7 Support',
              'Healthcare support whenever you need it.',
            ),

            _featureTile(
              Icons.security,
              'Patient Care & Safety',
              'Focus on patient comfort, privacy and safety.',
            ),

            _featureTile(
              Icons.computer,
              'Modern Technology',
              'Smart and organized hospital management system.',
            ),

            const SizedBox(height: 25),

            // Contact Information
            _sectionTitle('Contact Information'),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [

                  _contactTile(
                    Icons.location_on,
                    'Address',
                    'Dhaka, Bangladesh',
                    Colors.blue,
                  ),

                  const Divider(height: 25),

                  _contactTile(
                    Icons.phone,
                    'Phone',
                    '+880 1234567890',
                    Colors.green,
                  ),

                  const Divider(height: 25),

                  _contactTile(
                    Icons.email,
                    'Email',
                    'info@smarthospital.com',
                    Colors.orange,
                  ),

                  const Divider(height: 25),

                  _contactTile(
                    Icons.language,
                    'Website',
                    'www.smarthospital.com',
                    Colors.purple,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Footer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.favorite,
                    color: Colors.white,
                    size: 30,
                  ),

                  SizedBox(height: 10),

                  Text(
                    'Your Health, Our Responsibility',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    '© 2026 Smart Hospital. All Rights Reserved.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  // Section Title
  static Widget _sectionTitle(String title) {
    return Row(
      children: [
        Container(
          height: 25,
          width: 4,
          decoration: BoxDecoration(
            color: const Color(0xff2878B5),
            borderRadius: BorderRadius.circular(5),
          ),
        ),

        const SizedBox(width: 10),

        Text(
          title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: Color(0xff173B68),
          ),
        ),
      ],
    );
  }

  // Statistics Card
  static Widget _statCard(
      IconData icon,
      String value,
      String title,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 30),

          const SizedBox(height: 10),

          Text(
            value,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xff173B68),
            ),
          ),

          const SizedBox(height: 5),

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

  // Service Card
  static Widget _serviceCard(
      IconData icon,
      String title,
      String description,
      Color color,
      ) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),

        leading: CircleAvatar(
          radius: 25,
          backgroundColor: color.withOpacity(0.12),
          child: Icon(icon, color: color),
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),

        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            description,
            style: const TextStyle(
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ),
      ),
    );
  }

  // Feature Tile
  static Widget _featureTile(
      IconData icon,
      String title,
      String description,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 2),

          const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 22,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Color(0xff173B68),
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Contact Tile
  static Widget _contactTile(
      IconData icon,
      String title,
      String value,
      Color color,
      ) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: color.withOpacity(0.12),
          child: Icon(icon, color: color),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
