import 'package:elearning/pages/instruktor/course/instruktor_course_page.dart';
import 'package:elearning/pages/instruktor/course/tambah_course_page.dart';
import 'package:elearning/pages/instruktor/main/instruktor_home_page.dart';
import 'package:elearning/pages/main/chat_page.dart';
import 'package:elearning/pages/main/profile_page.dart';
import 'package:flutter/material.dart';

class InstruktorFooterPage extends StatefulWidget {
  const InstruktorFooterPage({super.key});

  @override
  State<InstruktorFooterPage> createState() => _InstruktorFooterPageState();
}

class _InstruktorFooterPageState extends State<InstruktorFooterPage> {
  int currentIndex = 0;

  final pages = [
    const InstruktorHomePage(),
    const InstruktorCoursePage(),
    const TambahCoursePage(),
    const ChatPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        selectedLabelStyle:
            const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_outlined),
            activeIcon: Icon(Icons.book_rounded),
            label: 'Kursus',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            activeIcon: Icon(Icons.add_circle_rounded),
            label: 'Tambah',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_outlined),
            activeIcon: Icon(Icons.chat_rounded),
            label: 'Pesan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
