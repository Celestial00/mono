import 'package:admin/Controllers/Admin_Controller.dart';
import 'package:admin/Models/Auth_Model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:url_launcher/url_launcher.dart';

dynamic studentInfoBottomSheet(
  BuildContext context,
  AuthModel student,
  String option,
) {
  String? selectedHostel;
  String? selectedSection;
  String? selectedRoom;

  // Hostel Data
  final hostelList = <Map<String, dynamic>>[
    {"Name": "Allama Iqbal Hostel", "Rooms": 105, "Section": null},
    {"Name": "Government Federal Hostel", "Rooms": 114, "Section": null},
    {
      "Name": "Lal Shahbaz Hostel",
      "Rooms": 103,
      "Section": ["Other-Province students"],
    },
    {
      "Name": "Blocks Hostels (Foreign Students)",
      "Rooms": 30,
      "Section": ["A", "B", "C", "D"],
    },
    {
      "Name": "Shaheed Zulfiquar Ali Bhutto Hostel",
      "Rooms": 50,
      "Section": null,
    },
    {
      "Name": "Shaheed Benazir Bhutto International Hostel",
      "Rooms": 96,
      "Section": [
        "Local Students Wing",
        "Foreign Students Wing",
        "Other-Province Students Wing",
      ],
    },
    {
      "Name": "Khan Bahadur Syed Allahando Shah Hostel",
      "Rooms": 80,
      "Section": null,
    },
    {"Name": "Makhdoom Ameen Faheem Hostel", "Rooms": 46, "Section": null},
    {"Name": "Post Graduate Girls Hostel", "Rooms": 102, "Section": null},
    {
      "Name": "Marvi Girls Hostel",
      "Rooms": 165,
      "Section": ["A", "B", "C", "A-2", "B-2"],
    },
    {
      "Name": "Undergraduate Girls Hostel",
      "Rooms": 102,
      "Section": ["A", "B"],
    },
  ];

  return Get.bottomSheet(
    StatefulBuilder(
      builder: (context, setState) {
        final List<String> hostels = hostelList
            .map((e) => e['Name'].toString())
            .toList();

        final List<String> sections = selectedHostel != null
            ? (hostelList.firstWhere(
                        (h) => h['Name'] == selectedHostel,
                      )['Section']
                      is List
                  ? List<String>.from(
                      hostelList.firstWhere(
                        (h) => h['Name'] == selectedHostel,
                      )['Section'],
                    )
                  : [])
            : [];

        final List<String> rooms = selectedHostel != null
            ? List.generate(
                hostelList.firstWhere(
                  (h) => h['Name'] == selectedHostel,
                )['Rooms'],
                (i) => "Room ${i + 1}",
              )
            : [];

        return Container(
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

                  _buildTextField(student.email),
                  const SizedBox(height: 12),
                  _buildTextField(student.studentId),
                  const SizedBox(height: 12),
                  _buildTextField(student.cnic),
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
                          side: const BorderSide(
                            width: 0.5,
                            color: Colors.grey,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),

                      onPressed: () async {
                        final Uri url = Uri.parse(student.documents);
                        if (await canLaunchUrl(url)) {
                          await launchUrl(
                            url,
                            mode: LaunchMode.externalApplication,
                          );
                        } else {
                          Get.snackbar(
                            "Error",
                            "Could not open the document link",
                          );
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
                          const Icon(
                            Icons.open_in_browser,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  if (option == "Edit") ...[
                    Text(
                      "Allocation",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade900,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Hostel Dropdown
                    _buildDropdown(
                      label: "Select Hostel",
                      value: selectedHostel,
                      items: hostels,
                      onChanged: (val) {
                        setState(() {
                          selectedHostel = val;
                          selectedSection = null;
                          selectedRoom = null;
                        });
                      },
                    ),

                    const SizedBox(height: 12),

                    // Section Dropdown
                    if (sections.isNotEmpty)
                      _buildDropdown(
                        label: "Select Section",
                        value: selectedSection,
                        items: sections,
                        onChanged: (val) {
                          setState(() => selectedSection = val);
                        },
                      ),
                    if (sections.isNotEmpty) const SizedBox(height: 12),

                    // Room Dropdown
                    if (rooms.isNotEmpty)
                      _buildDropdown(
                        label: "Select Room",
                        value: selectedRoom,
                        items: rooms,
                        onChanged: (val) {
                          setState(() => selectedRoom = val);
                        },
                      ),

                    const SizedBox(height: 30),

                    // Approve Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          Get.back();

                          Get.find<AdminController>().allocateStudent(
                            student.uid,
                            selectedHostel!,
                            selectedRoom!,
                            selectedSection,
                          );
                        },
                        child: Text(
                          "Approve",
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 10),

                  // Delete Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        AdminController().deleteStudentFromId(student.uid);

                        Get.back();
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
        );
      },
    ),
  );
}

// Text Display Widget
Widget _buildTextField(String label, [tap = false]) {
  return GestureDetector(
    onTap: () {
      tap == false ? print('') : print('nope');
    },
    child: Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        label,
        style: GoogleFonts.poppins(fontSize: 15, color: Colors.grey.shade600),
      ),
    ),
  );
}

// Dropdown Helper
Widget _buildDropdown({
  required String label,
  required List<String> items,
  required String? value,
  required Function(String?) onChanged,
}) {
  return SizedBox(
    width: double.infinity, // Ensures it uses available width
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonFormField<String>(
        isExpanded: true,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.poppins(
            fontSize: 15,
            color: Colors.grey.shade600,
          ),
          border: InputBorder.none,
        ),
        initialValue: value,
        items: items
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(e, overflow: TextOverflow.ellipsis),
              ),
            )
            .toList(),
        onChanged: onChanged,
      ),
    ),
  );
}
