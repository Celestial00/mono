import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hostelpro/Controller/Auth_Controller.dart';
import 'package:hostelpro/Views/Student/Home_Page.dart';
import 'package:hostelpro/Views/Student/Logout_page.dart';
import 'package:hostelpro/Views/Student/Notification_Page.dart';
import 'package:hostelpro/Views/Student/Profile_Page.dart';

class MainStudent extends StatefulWidget {
  const MainStudent({super.key});

  @override
  State<MainStudent> createState() => _MainStudentState();
}

class _MainStudentState extends State<MainStudent> {
  int _index = 0;
  final _pages = <Widget>[
    HomePage(),
    ProfilePage(),
    NotificationPage(),
    LogoutPage(),
  ];

  void _onTap(int selectedIndex) {
    setState(() {
      _index = selectedIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        currentIndex: _index,
        onTap: _onTap,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_rounded),
            label: 'Profile',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'notification',
          ),
          BottomNavigationBarItem(
            icon: GestureDetector(
              onTap: () => Get.find<AuthController>().logOut(),
              child: Icon(Icons.logout),
            ),
            label: 'Logout',
          ),
        ],
      ),
    );
  }
}
