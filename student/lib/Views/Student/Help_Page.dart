import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  Future<bool> _requestPermission() async {
    if (Platform.isAndroid) {
      if (await Permission.manageExternalStorage.isGranted) return true;

      var status = await Permission.manageExternalStorage.request();
      return status.isGranted;
    }
    return true;
  }

  Future<void> saveToDevice(String assetPath, String fileName) async {
    try {
      ByteData data = await rootBundle.load(assetPath);
      final bytes = data.buffer.asUint8List();

      if (!await _requestPermission()) {
        Get.snackbar(
          "Permission Denied",
          "Cannot save file without permission.",
        );
        return;
      }

      Directory dir;
      if (Platform.isAndroid) {
        dir = Directory("/storage/emulated/0/Download");
        if (!dir.existsSync()) dir.createSync(recursive: true);
      } else {
        dir = await getApplicationDocumentsDirectory();
      }

      File file = File('${dir.path}/$fileName.pdf');
      await file.writeAsBytes(bytes, flush: true);

      Get.snackbar("Success", "File saved at: ${file.path}");
    } catch (e) {
      Get.snackbar("Error", e.toString());
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text("Help")),
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Read Before Registering',
                  style: GoogleFonts.poppins(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Register with Email you must remember...",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey.shade900,
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  "Register with Email you must remeber try to choose password you will remember and make sure Cnic is create or else your form will be Rejected",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey.shade900,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "1. Make Sure Files you are uploading are in Pdf Format, they must be Named with your Roll Number Ex: 2025TKL050.pdf",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey.shade900,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "2. To Download all the necessary documents, please tap the button below.",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey.shade900,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "3. Documents should contain challan, filled form, and other university provided forms.",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey.shade900,
                  ),
                ),
                const SizedBox(height: 30),
                GestureDetector(
                  onTap: () async {
                    await saveToDevice(
                      'assets/docs/hostel_form.pdf',
                      'Hostel_Documents',
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        "Download",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
