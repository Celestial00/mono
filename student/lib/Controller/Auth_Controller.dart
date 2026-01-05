import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:hostelpro/Model/Auth_Model.dart';
import 'package:hostelpro/Views/Auth/Login_Page.dart';
import 'package:hostelpro/Views/Student/Main_Page.dart';
import 'package:hostelpro/Views/Student/Waiting_Page.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supa;

class AuthController extends GetxController {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final supa.SupabaseClient _supaClient = supa.Supabase.instance.client;

  // Reactive Variables

  Rxn<User> firebaseUser = Rxn<User>();
  Rxn<AuthModel> fireStoreUser = Rxn<AuthModel>();
  var isLoading = false.obs;

  // Loading user for approval

  Future<void> _loaduser() async {
    final user = _firebaseAuth.currentUser;

    if (user == null) {
      Get.snackbar("Error", "No user is signed in");
      return;
    }

    DocumentSnapshot userDoc = await _firebaseFirestore
        .collection("users")
        .doc(user.uid)
        .get();

    if (!userDoc.exists) {
      Get.snackbar("Error", "User not found in Firestore");
      return;
    }

    fireStoreUser.value = AuthModel.fromDoc(
      user.uid,
      userDoc.data() as Map<String, dynamic>,
    );
  }

  // Registeration

  Future<void> Register(
    String Email,
    String Password,
    String Cnic,
    String StudentId,
    File file,
  ) async {
    try {
      isLoading.value = true;
      var tmpId = await _firebaseAuth.createUserWithEmailAndPassword(
        email: Email,
        password: Password,
      );

      final fileName =
          "upload/${tmpId.user!.uid}_${DateTime.now().millisecondsSinceEpoch}.pdf";

      await _supaClient.storage.from('Files').upload(fileName, file);

      final publicURL = _supaClient.storage
          .from('Files')
          .getPublicUrl(fileName);

      await _firebaseFirestore.collection("users").doc(tmpId.user!.uid).set({
        "uid": tmpId.user!.uid,
        "email": Email,
        "cnic": Cnic,
        "studentId": StudentId,
        "hostel": "Not Allocated",
        "room": "Not Allocated",
        "section": "Not Allocated",
        "documents": publicURL,
        "approved": false,
      });

      Get.snackbar("Success", "Registration complete!");
      Get.to(() => LoginPage());
    } catch (e) {
      String errorMessage = e is FirebaseAuthException
          ? e.message ?? "Unknown authentication error"
          : e.toString();
      Get.snackbar("Error", errorMessage);
    } finally {
      isLoading.value = false;
    }
  }

  // For Login

  Future<void> Login(String Email, String Pass) async {
    try {
      isLoading.value = true;

      await _firebaseAuth.signInWithEmailAndPassword(
        email: Email,
        password: Pass,
      );

      await _loaduser();

      if (fireStoreUser.value!.approved == false) {
        Get.offAll(() => WaitingPage());
      } else {
        Get.offAll(() => MainStudent());
      }
    } catch (e) {
      String errorMessage = e is FirebaseAuthException
          ? e.message ?? "Unknown authentication error"
          : e.toString();
      Get.snackbar("Error", errorMessage);
    } finally {
      isLoading.value = false;
    }
  }

  // for lougout

  Future<void> logOut() async {
    try {
      fireStoreUser.value = null;
      await _firebaseAuth.signOut();
      Get.offAll(() => LoginPage());
    } catch (e) {
      String errorMessage = e is FirebaseAuthException
          ? e.message ?? "Unknown authentication error"
          : e.toString();
      Get.snackbar("Error", errorMessage);
    }
  }
}
