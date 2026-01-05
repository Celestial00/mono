import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:hostelpro/Model/Complaint_Model.dart';

class ComplaintController extends GetxController {
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;

  final Rxn<List<ComplaintModel>> complaintsList = Rxn<List<ComplaintModel>>();

  @override
  void onReady() {
    getComplaint();
    super.onReady();
  }

  getComplaint() async {
    try {
      _fireStore.collection("complaints").snapshots().listen((snapshot) {
        complaintsList.value = snapshot.docs
            .map((item) => ComplaintModel.fromDoc(item.id, item.data()))
            .toList();
      });
    } catch (err) {
      Get.snackbar("some err", err.toString());
    }
  }

  Future<void> uploadComplaint(ComplaintModel complaint) async {
    try {
      final docRef = await _fireStore
          .collection("complaints")
          .add(complaint.toMap());
      docRef.update({"id": docRef.id});
    } catch (err) {
      Get.snackbar("Some Error", err.toString());
    }
  }

  Future<void> updateComplaint(String id) async {
    try {
      await _fireStore.collection("complaints").doc(id).update({
        "status": "inprogress",
      });
    } catch (err) {
      Get.snackbar("Some Error", err.toString());
    }
  }

  Future<void> deleteComplaint(String id) async {
    try {
      await _fireStore.collection("complaints").doc(id).delete();
    } catch (err) {
      Get.snackbar("Some Error", err.toString());
    }
  }
}


