import 'package:admin/Models/Auth_Model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';


class AdminController extends GetxController {
  final FirebaseFirestore fireStore = FirebaseFirestore.instance;

  Rxn<List<AuthModel>> studentsData = Rxn();
  Rxn<List<AuthModel>> allStudentsData = Rxn();

  @override
  void onReady() {
    getStudentsData();
    super.onReady();
  }

  Future<void> getStudentsData() async {
    try {
      fireStore.collection("users").snapshots().listen((snapshot) {
        studentsData.value = snapshot.docs
            .map((item) => AuthModel.fromDoc(item.id, item.data()))
            .toList();
      });
    } catch (err) {
      err is FirebaseException
          ? Get.snackbar('Error', err.toString())
          : Get.snackbar("Error of unknow origin", err.toString());
    }
  }

  List<AuthModel>? getOnlyNotApprovedStudentData() {
    return studentsData.value?.where((item) => item.approved != true).toList();
  }

  Future<void> deleteStudentFromId(String id) async {
    try {
      await fireStore.collection("users").doc(id).delete();
      Get.snackbar('Success', 'Student deleted successfully');
    } catch (err) {
      err is FirebaseException
          ? Get.snackbar('Error', err.message ?? 'Firebase Error')
          : Get.snackbar('Error', err.toString());
    }
  }

  Future<void> allocateStudent(
    String id,
    String hostel,
    String room, [
    String? section,
  ]) async {
    try {
      final sectionValue = (section == null || section.isEmpty)
          ? 'No Section In This Hostel'
          : section;

      await fireStore.collection("users").doc(id).update({
        "hostel": hostel,
        "room": room,
        "approved": true,
        "section": sectionValue,
      });
    } catch (err) {
      err is FirebaseException
          ? Get.snackbar('Error', err.message ?? 'Firebase Error')
          : Get.snackbar('Error', err.toString());
    }
  }
}
