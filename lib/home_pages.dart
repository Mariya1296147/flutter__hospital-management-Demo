
import 'package:flutter/material.dart';
import 'package:flutter_project_hospital/pages/HomeDesian.dart';
import 'package:flutter_project_hospital/route/custom_drawer_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FC),

      appBar: AppBar(
        title: const Text(
          'Hospital Management',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xff1565C0),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),

      // Drawer
      drawer: const CustomDrawer(),

      // Home Design Page
      body: const HospitalHomeDesign(),
    );
  }
}
