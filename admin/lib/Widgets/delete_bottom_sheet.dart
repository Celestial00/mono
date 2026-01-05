import 'package:admin/Controllers/Admin_Controller.dart';
import 'package:admin/Models/Auth_Model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:url_launcher/url_launcher.dart';

dynamic studentInfoBottomSheetDelete(
  BuildContext context,
  AuthModel student,
  String s,
) {
  String? selectedHostel;
  String? selectedSection;
  String? selectedRoom;

  // Hostel Data

  return Get.bottomSheet(
    Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.80,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Center(
                child: Text(
                  "Student Information",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Document button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(width: 0.5, color: Colors.grey),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () async {
                    try {
                      final Uri url = Uri.parse(student.documents);
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url, mode: LaunchMode.inAppBrowserView);
                      } else {
                        Get.snackbar(
                          "Error",
                          "Could not open the document link",
                        );
                      }
                    } catch (e) {
                      Get.snackbar("Unexpected Error", e.toString());
                    }
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Documents ",
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          color: Colors.white,
                        ),
                      ),
                      const Icon(Icons.open_in_browser, color: Colors.white),
                    ],
                  ),
                ),
              ),



              // Text(
              //   "Allocation",
              //   style: GoogleFonts.poppins(
              //     fontSize: 18,
              //     fontWeight: FontWeight.w600,
              //     color: Colors.grey.shade900,
              //   ),
              // ),

              // const SizedBox(height: 20),

              // const SizedBox(height: 30),

              // Approve Button
              // SizedBox(
              //   width: double.infinity,
              //   child: ElevatedButton(
              //     style: ElevatedButton.styleFrom(
              //       backgroundColor: Colors.black,
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(12),
              //       ),
              //       padding: const EdgeInsets.symmetric(vertical: 14),
              //     ),
              //     onPressed: () {
              //       Get.back();

              //       Get.find<AdminController>().allocateStudent(
              //         student.uid,
              //         selectedHostel!,
              //         selectedRoom!,
              //         selectedSection,
              //       );
              //     },
              //     child: Text(
              //       "Approve",
              //       style: GoogleFonts.poppins(
              //         fontSize: 15,
              //         color: Colors.white,
              //       ),
              //     ),
              //   ),
              // ),
              // const SizedBox(height: 10),

              // Delete Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                
                  ),
                  onPressed: () {
                    Get.back();
                    AdminController().deleteStudentFromId(student.uid);
                    Get.back();
                    // debugPrint("Deleted allocation for ${student.uid}");
                  },
                  child: Text(
                    "Delete",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    ),
  );
}
