
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hostelpro/Controller/Auth_Controller.dart';

Future<dynamic> userBottomSheet(String Title) {
  var authController = Get.find<AuthController>();

  var user = {
    "Hostel": authController.fireStoreUser.value?.hostel ?? "Not Assigned",
    "Room": authController.fireStoreUser.value?.room ?? "Not Assigned",
    "Section": authController.fireStoreUser.value?.section ?? "Not Assigned",
  };

  Widget buildField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300, width: 1),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              value,
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[800]),
            ),
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  Widget buildHeader() {
    return Column(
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
            Title,
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  return Get.bottomSheet(
    Container(
      width: double.infinity,
      height: 400,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildHeader(),

              if (Title == "Room Allocation") ...[
                buildField("Room", user["Room"]!),
                buildField("Hostel", user["Hostel"]!),
                buildField("Section", user["Section"]!),
              ] else if (Title == "Fees") ...[
                buildField("Total Fees", "Rs. 150,000"),
                buildField("Paid", "Rs. 100,000"),
                buildField("Remaining", "Rs. 50,000"),
                buildField("Last Payment Date", "12th October 2025"),
              ] else if (Title == "Complaints") ...[
                buildField("Recent Complaint", "Leaking tap in bathroom"),
                buildField("Status", "In Progress"),
                buildField("Filed On", "22nd October 2025"),
              ] else if (Title == "Attendance") ...[
                buildField("Total Days", "120"),
                buildField("Days Present", "110"),
                buildField("Days Absent", "10"),
                buildField("Attendance Percentage", "91.7%"),
              ] 
            ],
          ),
        ),
      ),
    ),
  );
}
