import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hostelpro/Controller/Auth_Controller.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Profile',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
              Divider(color: Colors.grey.shade300),

              Center(
                child: Icon(
                  Icons.account_circle_rounded,
                  color: Colors.blueAccent,
                  size: 135,
                ),
              ),

              const SizedBox(height: 10),

              // Profile Details
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: Obx(() {
                    var user = Get.find<AuthController>().fireStoreUser.value;
                    if (user == null) {
                      return Center(child: CircularProgressIndicator());
                    }

                    final profileInfo = [
                      {'title': 'Email', 'value': user.email},
                      {'title': 'CNIC', 'value': user.cnic},
                      {'title': 'Student ID', 'value': user.studentId},
                      {'title': 'Hostel', 'value': user.hostel},
                      {'title': 'Room', 'value': user.room},
                    ];

                    return ListView.builder(
                      itemCount: profileInfo.length,
                      itemBuilder: (context, index) {
                        final info = profileInfo[index];
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xffe3f2fd),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                info['title']!,
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff0d47a1),
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                info['value']!,
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black87,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
