import 'package:elearning/pages/admin/course/admin_course_page.dart';
import 'package:elearning/pages/admin/main/admin_home_page.dart';
import 'package:elearning/pages/admin/payment/admin_payment_page.dart';
import 'package:elearning/pages/admin/user/user_page.dart';
import 'package:elearning/pages/main/profile_page.dart';
import 'package:flutter/material.dart';

class AdminFooterPage extends StatefulWidget {
  const AdminFooterPage({super.key});

  @override
  State<AdminFooterPage> createState() => _AdminFooterPageState();
}

class _AdminFooterPageState extends State<AdminFooterPage> {
  int currentIndex = 0;

  final pages = [
    const AdminHomePage(),
    const UserPage(),
    const AdminCoursePage(),
    const AdminPaymentPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: currentIndex,
          onTap: (index) => setState(() => currentIndex = index),
          selectedItemColor: Colors.orangeAccent,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          selectedLabelStyle:
              const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_alt_outlined),
              activeIcon: Icon(Icons.people_alt_rounded),
              label: 'Pengguna',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_outlined),
              activeIcon: Icon(Icons.menu_book_rounded),
              label: 'Kursus',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart_outlined),
              activeIcon: Icon(Icons.bar_chart_rounded),
              label: 'Laporan',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings_rounded),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}
