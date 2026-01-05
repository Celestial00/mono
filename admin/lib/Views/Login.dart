import 'package:admin/Views/Dashboard.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:hostelpro/Views/Admin/Dashboard.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AdminAuthPage extends StatefulWidget {
  const AdminAuthPage({super.key});

  @override
  State<AdminAuthPage> createState() => _AdminAuthPageState();
}

class _AdminAuthPageState extends State<AdminAuthPage> {
  var dummyData = {"Email": "admin@usindh.edu.pk", "Password": "password"};
  bool _obscurePassword = true;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  void userSave() async {
    var pref = await SharedPreferences.getInstance();
    pref.setBool("isLoggedIn", true);
  }

  Future<bool> checkUser() async {
    var pref = await SharedPreferences.getInstance();
    return pref.getBool("isLoggedIn") ?? false;
  }

  void adminAuth() {
  
    if (_emailController.text.isBlank! && _passController.text.isBlank!) {
      Get.snackbar(
        backgroundColor: Colors.red.shade600,
        colorText: Colors.white,

        "Error",
        "Email, CNIC and Password cannot be empty",
      );

      return;
    }
    if (_emailController.text.toLowerCase() ==
            dummyData["Email"]?.toLowerCase() &&
        _passController.text == dummyData["Password"]) {
      userSave();
      Get.offAll(() => Dashboard());
    } else {
      Get.snackbar(
        "Email or password incorrect",
        "Entered email or password is incorrect",
      );

      return;
    }
  }

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    bool isLoggedIn = await checkUser();
    if (isLoggedIn) {
      // Get.off();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 🏫 Logo
                Image.asset('assets/imgs/Hope.png', width: 200, height: 200),

                // 🏠 Title
                Text(
                  'ADMIN LOGIN',
                  style: GoogleFonts.poppins(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 20),

                // 👤 Username / Email
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    hintText: 'Email',
                    hintStyle: GoogleFonts.poppins(),
                    prefixIcon: const Icon(Icons.person_outline),
                    filled: true,
                    fillColor: Colors.grey[100],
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
                const SizedBox(height: 20),

                // 🔒 Password Field
                TextField(
                  controller: _passController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    hintStyle: GoogleFonts.poppins(),
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                    filled: true,
                    fillColor: Colors.grey[100],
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

                // Forgot password
                const SizedBox(height: 25),

                // 🔵 Sign In Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => adminAuth(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'SIGN IN',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                Text(
                  textAlign: TextAlign.center,

                  "Warning Any If Any Student Attempts To Login In Admin Dashboard Will Face Suspension",
                  style: GoogleFonts.poppins(fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
