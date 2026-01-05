import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hostelpro/Controller/Auth_Controller.dart';
import 'package:hostelpro/Controller/Complaint_Controller.dart';
import 'package:hostelpro/Model/Complaint_Model.dart';
import 'package:hostelpro/Widgets/bottom_sheet.dart';
import 'package:hostelpro/Widgets/user_bottom_sheet.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> quickLinks = [
      {
        'icon': Icons.airline_seat_individual_suite,
        "Title": "Room Allocation",
        "bottomSheet": () {
          userBottomSheet("Room Allocation");
        },
      },
      {
        'icon': Icons.attach_money,
        "Title": "Fees",
        "bottomSheet": () {
          userBottomSheet("Fees");
        },
      },
      {
        'icon': Icons.dangerous_outlined,
        "Title": "Complaints",
        "bottomSheet": () {
          userBottomSheet("Complaints");
        },
      },
      {
        'icon': Icons.bookmark_sharp,
        "Title": "Attendance",
        "bottomSheet": () {
          userBottomSheet("Attendance");
        },
      },
    ];

    TextEditingController complainTitleTextController = TextEditingController();
    TextEditingController complainMessageTextController =
        TextEditingController();

    final ComplaintController complaintController =
        Get.find<ComplaintController>();

    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            // Custom AppBar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dashboard',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Student',
                        style: GoogleFonts.poppins(
                          color: Colors.grey.shade700,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      const Icon(
                        Icons.account_circle_rounded,
                        color: Colors.blueAccent,
                        size: 30,
                      ),

                      Obx(() {
                        var cur =
                            Get.find<AuthController>().fireStoreUser.value;
                        if (cur == null) return SizedBox();
                        return Text(
                          cur.studentId.toString(),
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),

            Divider(color: Colors.grey.shade300),

            // Scrollable Body
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Quick Links
                      Text(
                        'Quick Links',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: quickLinks.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 3.5,
                            ),
                        itemBuilder: (context, index) {
                          var Qlink = quickLinks[index];
                          return GestureDetector(
                            onTap: () {
                              Qlink['bottomSheet']();
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color(0xffbbdefb),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Qlink['icon'],
                                    color: const Color(0xff0d47a1),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    Qlink["Title"],
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w400,
                                      color: const Color(0xff0d47a1),
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      // Room Management
                      Text(
                        'Room Management',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Obx(() {
                                  var cur = Get.find<AuthController>()
                                      .fireStoreUser
                                      .value;
                                  if (cur == null) return SizedBox();

                                  return Text.rich(
                                    TextSpan(
                                      text: "Assigned Room: ",
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: cur.room,
                                          style: const TextStyle(
                                            color: Colors.blue,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Obx(() {
                              var cur = Get.find<AuthController>()
                                  .fireStoreUser
                                  .value;
                              if (cur == null) return SizedBox();

                              return Text(
                                cur.hostel,
                                style: GoogleFonts.poppins(
                                  color: Colors.black87,
                                  fontSize: 13,
                                ),
                              );
                            }),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Fee Management
                      Text(
                        'Fee Management',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text.rich(
                              TextSpan(
                                text: "Pending Dues: ",
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                children: [
                                  const TextSpan(
                                    text: "PKR 15,000",
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: const [
                                    Icon(Icons.account_balance, size: 20),
                                    SizedBox(width: 10),
                                    Icon(Icons.receipt_long, size: 20),
                                  ],
                                ),
                                ElevatedButton.icon(
                                  onPressed: () {
                                    Get.snackbar(
                                      duration: Duration(seconds: 1),
                                      "Receipt Downloading",
                                      "Wait for a moment",
                                      backgroundColor: Colors.blueAccent,
                                      colorText: Colors.white,
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.download_rounded,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  label: Text(
                                    "Download Receipt",
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xff22c55e),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 15,
                                      vertical: 10,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Complaint Tracking
                      Text(
                        'Complaint Tracking',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// For User Complaints
                            Obx(() {
                              final complaints =
                                  complaintController.complaintsList.value;

                              if (complaints == null) {
                                return CircularProgressIndicator();
                              }

                              return complaints.isEmpty
                                  ? Text(
                                      'No Complaints',
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                      ),
                                    )
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount: complaints.length,
                                      itemBuilder: (context, index) {
                                        final complaint = complaints[index];
                                        return Container(
                                          padding: const EdgeInsets.all(12),
                                          margin: const EdgeInsets.symmetric(
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.grey.shade400,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      " ${complaint.title}",
                                                      style:
                                                          GoogleFonts.poppins(
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Text(
                                                      "Status: ${complaint.status}",
                                                      style:
                                                          GoogleFonts.poppins(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                    ),

                                                    const SizedBox(height: 20),

                                                    // Submit Button
                                                    SizedBox(
                                                      width: double.infinity,
                                                      child: ElevatedButton(
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              Colors.blueAccent,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  12,
                                                                ),
                                                          ),
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                vertical: 14,
                                                              ),
                                                        ),
                                                        onPressed: () {
                                                          bottomSheet(
                                                            complaint.title,
                                                            complaint.message,
                                                            complaint.id,
                                                            "Student",
                                                          );
                                                        },
                                                        child: Text(
                                                          "Details",
                                                          style:
                                                              GoogleFonts.poppins(
                                                                fontSize: 15,
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(height: 10),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    );
                            }),

                            /// For User Complaints
                            const SizedBox(height: 15),
                            Divider(color: Colors.grey.shade300),
                            const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  enterComplaintBottomSheet(
                                    complainTitleTextController,
                                    complainMessageTextController,
                                    complaintController,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red.shade400,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                child: Text(
                                  'Submit New Complaint',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Bottom Sheet

  Future<dynamic> enterComplaintBottomSheet(
    TextEditingController complainTitleTextController,
    TextEditingController complainMessageTextController,
    ComplaintController complaintController,
  ) {
    return Get.bottomSheet(
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              Center(
                child: Text(
                  "Submit Complaint",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // 👤 Name Field
              TextField(
                controller: complainTitleTextController,
                decoration: InputDecoration(
                  hintText: 'Enter Complaint Title',
                  hintStyle: GoogleFonts.poppins(),

                  filled: true,
                  fillColor: Colors.grey[100],
                  alignLabelWithHint: true,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 20,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // 📝 Complaint Field
              TextField(
                controller: complainMessageTextController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Enter your complaint here...',
                  hintStyle: GoogleFonts.poppins(),

                  filled: true,
                  fillColor: Colors.grey[100],
                  alignLabelWithHint: true,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 15,
                    horizontal: 20,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // 🔘 Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () {
                    var user = Get.find<AuthController>().fireStoreUser.value;

                    if (user == null) {
                      throw Error();
                    }

                    complaintController.uploadComplaint(
                      ComplaintModel(
                        id: '',
                        senderName: user.email,
                        senderRollNumber: user.studentId,
                        message: complainMessageTextController.text,
                        status: "new",
                        title: complainTitleTextController.text,
                      ),
                    );

                    Get.back();
                    Get.snackbar(
                      "Complaint Sent",
                      "you will be notified when the complaint is fixed",
                    );
                  },

                  icon: const Icon(Icons.send, color: Colors.white),
                  label: Text(
                    "SUBMIT",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // ❌ Close Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Get.back();
                  },
                  icon: const Icon(Icons.close, color: Colors.red),
                  label: Text(
                    "CLOSE",
                    style: GoogleFonts.poppins(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
