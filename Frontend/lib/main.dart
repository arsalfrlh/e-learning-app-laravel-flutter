import 'dart:io';

import 'package:elearning/pages/admin/main/admin_footer_page.dart';
import 'package:elearning/pages/auth/login_page.dart';
import 'package:elearning/pages/instruktor/main/instruktor_footer_page.dart';
import 'package:elearning/pages/student/main/footer_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  final prefs = await SharedPreferences.getInstance();
  final role = prefs.getString("role") ?? "";
  final status = prefs.getBool("statusLogin") ?? false;

  runApp(MyApp(role: role, status: status));
}

class MyApp extends StatelessWidget {
  final String role;
  final bool status;

  const MyApp({Key? key, required this.role, required this.status}) : super(key: key);

  Widget getInitialPage() {
    if (!status) {
      return LoginPage();
    }

    switch (role) {
      case "admin":
        return AdminFooterPage();
      case "instructor":
        return InstruktorFooterPage();
      case "student":
        return FooterPage();
      default:
        return LoginPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "E-Learning",
      debugShowCheckedModeBanner: false,
      home: getInitialPage(),
    );
  }
}

class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  }
}