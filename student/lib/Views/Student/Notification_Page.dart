import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> notifications = [
      {
        'title': 'Hostel Fee Due',
        'subtitle': 'Submit your hostel fee by 10th Oct.',
        'icon': Icons.notifications_active_outlined,
      },
      {
        'title': 'Room Inspection',
        'subtitle': 'Routine room inspection tomorrow at 9 AM.',
        'icon': Icons.meeting_room_outlined,
      },
      {
        'title': 'Complaint Update',
        'subtitle': 'Your complaint has been marked as resolved.',
        'icon': Icons.done_all_outlined,
      },
    ];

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
                    'Notifications',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      height: 1.3,
                    ),
                  ),
                  Icon(Icons.notifications, color: Colors.blueAccent, size: 30),
                ],
              ),
              Divider(color: Colors.grey.shade300),

              const SizedBox(height: 10),

              // Notification List
              Expanded(
                child: ListView.builder(
                  itemCount: notifications.length,
                  itemBuilder: (context, index) {
                    final notif = notifications[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xffe3f2fd),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        children: [
                          Icon(notif['icon'], color: const Color(0xff0d47a1)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  notif['title'],
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xff0d47a1),
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  notif['subtitle'],
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black87,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
