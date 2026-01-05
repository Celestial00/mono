import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

  // Static student data
  final List<Map<String, dynamic>> students = const [
    {"name": "Ali Khan", "totalDays": 30, "absentDays": 3},
    {"name": "Bilal Ahmed", "totalDays": 28, "absentDays": 5},
    {"name": "Sara Malik", "totalDays": 30, "absentDays": 1},
    {"name": "Ayesha Noor", "totalDays": 29, "absentDays": 2},
    {"name": "Hassan Raza", "totalDays": 30, "absentDays": 6},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Student Attendance",
          style: GoogleFonts.poppins(color: Colors.black),
        ),

        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          final total = student['totalDays'];
          final absent = student['absentDays'];
          final present = total - absent;
          final percent = ((present / total) * 100).toStringAsFixed(1);

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),

            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Student name
                  Text(
                    student['name'],
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Attendance info rows
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total Days:",
                        style: GoogleFonts.poppins(fontSize: 14),
                      ),
                      Text(
                        "$total",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Absent Days:",
                        style: GoogleFonts.poppins(fontSize: 14),
                      ),
                      Text(
                        "$absent",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Attendance:",
                        style: GoogleFonts.poppins(fontSize: 14),
                      ),
                      Text(
                        "$percent%",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
