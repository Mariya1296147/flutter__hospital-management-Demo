
import 'package:flutter/material.dart';

import 'package:flutter_project_hospital/pages/login.dart';
import 'package:flutter_project_hospital/pages/Admission.dart';
import 'package:flutter_project_hospital/pages/about_page.dart';
import 'package:flutter_project_hospital/pages/appointments_page.dart';
import 'package:flutter_project_hospital/pages/billing.dart';
import 'package:flutter_project_hospital/pages/dashboard_page.dart';
import 'package:flutter_project_hospital/pages/department.dart';
import 'package:flutter_project_hospital/pages/doctors_page.dart';
import 'package:flutter_project_hospital/pages/laboratory.dart';
import 'package:flutter_project_hospital/pages/patients_page.dart';
import 'package:flutter_project_hospital/pages/pharmacy.dart';
import 'package:flutter_project_hospital/pages/reports.dart';

class AppRoutes {
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String patients = '/patients';
  static const String doctors = '/doctors';
  static const String appointments = '/appointments';
  static const String departments = '/departments';
  static const String admissions = '/admissions';
  static const String laboratory = '/laboratory';
  static const String pharmacy = '/pharmacy';
  static const String billing = '/billing';
  static const String reports = '/reports';
  static const String about = '/about';

  static Map<String, WidgetBuilder> routes = {
    '/': (context) => const LoginPage(),
    login: (context) => const LoginPage(),

    dashboard: (context) => const DashboardPage(),
    patients: (context) => const PatientsPage(),
    doctors: (context) => const DoctorsPage(),
    appointments: (context) => const AppointmentsPage(),

    departments: (context) => const DepartmentsPage(),
    admissions: (context) => const AdmissionsPage(),
    laboratory: (context) => const LaboratoryPage(),
    pharmacy: (context) => const PharmacyPage(),
    billing: (context) => const BillingPage(),
    reports: (context) => const ReportsPage(),

    about: (context) => const AboutPage(),
  };
}
