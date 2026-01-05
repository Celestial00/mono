import 'package:admin/Controllers/Complaint_Controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:hostelpro/Controller/Complaint_Controller.dart';

Future<dynamic> bottomSheet(
  String title,
  String message,
  String id,
  String role,
) {
  final controller = Get.find<ComplaintController>();

  return Get.bottomSheet(
    Container(
      width: double.infinity,
      height: 350,
      decoration: BoxDecoration(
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
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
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

              Center(
                child: Text(
                  "Complaint",
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  title.capitalizeFirst!,
                  style: GoogleFonts.poppins(fontSize: 18),
                ),
              ),

              SizedBox(height: 10),

              Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  message,
                  style: GoogleFonts.poppins(
                    height: 1,
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),

                child: role == "Admin"
                    ? Column(
                        children: [
                          SizedBox(height: 12),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  side: BorderSide(
                                    color: Colors.grey.shade500,
                                    width: 0.5,
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 15,
                                ),
                              ),
                              onPressed: () {
                                controller.updateComplaint(id);
                                Get.back();
                              },

                              child: Text(
                                'Mark As In Progress',
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 12),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red.shade400,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 15,
                                ),
                              ),
                              onPressed: () {
                                controller.deleteComplaint(id);
                                Get.back();
                              },

                              child: Text(
                                'Delete',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
