
import 'package:flutter/material.dart';
import 'routes.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  static const Color primary = Color(0xff173B68);
  static const Color lightBlue = Color(0xffDCE9F7);

  void openPage(BuildContext context, String route) {
    Navigator.pop(context);
    Navigator.pushReplacementNamed(context, route);
  }

  void logout(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: primary,
      child: Column(
        children: [
          // Drawer Header
          Container(
            width: double.infinity,
            height: 180,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xff102C50),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.local_hospital,
                  size: 48,
                  color: Colors.white,
                ),
                SizedBox(height: 12),
                Text(
                  'Smart Hospital',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Management System',
                  style: TextStyle(
                    color: lightBlue,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          // Menu Items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 10),
              children: [
                _menuItem(
                  context,
                  Icons.dashboard,
                  'Dashboard',
                  AppRoutes.dashboard,
                ),
                _menuItem(
                  context,
                  Icons.people,
                  'Patients',
                  AppRoutes.patients,
                ),
                _menuItem(
                  context,
                  Icons.medical_services,
                  'Doctors',
                  AppRoutes.doctors,
                ),
                _menuItem(
                  context,
                  Icons.calendar_month,
                  'Appointments',
                  AppRoutes.appointments,
                ),
                _menuItem(
                  context,
                  Icons.apartment,
                  'Departments',
                  AppRoutes.departments,
                ),
                _menuItem(
                  context,
                  Icons.local_hospital,
                  'Admissions',
                  AppRoutes.admissions,
                ),
                _menuItem(
                  context,
                  Icons.biotech,
                  'Laboratory',
                  AppRoutes.laboratory,
                ),
                _menuItem(
                  context,
                  Icons.medication,
                  'Pharmacy',
                  AppRoutes.pharmacy,
                ),
                _menuItem(
                  context,
                  Icons.receipt_long,
                  'Billing',
                  AppRoutes.billing,
                ),
                _menuItem(
                  context,
                  Icons.bar_chart,
                  'Reports',
                  AppRoutes.reports,
                ),
              ],
            ),
          ),

          // Logout
          const Divider(
            color: Colors.white24,
            height: 1,
          ),

          ListTile(
            leading: const Icon(
              Icons.logout,
              color: Colors.redAccent,
            ),
            title: const Text(
              'Logout',
              style: TextStyle(
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () => logout(context),
          ),

          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _menuItem(
      BuildContext context,
      IconData icon,
      String title,
      String route,
      ) {
    return ListTile(
      leading: Icon(
        icon,
        color: Colors.white,
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 14,
        color: Colors.white54,
      ),
      onTap: () => openPage(context, route),
    );
  }
}
