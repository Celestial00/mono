class AuthModel {
  final String uid;
  final String email;
  final String cnic;
  final String studentId;
  final String hostel;
  final String room;
  final String section;
  final bool approved;
  final String documents;
  

  AuthModel({
    required this.uid,
    required this.email,
    required this.cnic,
    required this.studentId,
    required this.hostel,
    required this.room,
    required this.approved,
    required this.documents,
    required this.section,
  });

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "email": email,
      "cnic": cnic,
      "studentId": studentId,
      'room': room,
      'section': section,
      'hostel': hostel,
    };
  }

  factory AuthModel.fromDoc(String id, Map<String, dynamic>? data) {
    if (data == null) {
      throw ArgumentError("Firestore document data is null for user: $id");
    }
    return AuthModel(
      uid: id,
      email: data["email"] ?? "",
      cnic: data["cnic"] ?? "",
      studentId: data["studentId"] ?? "",
      hostel: data['hostel'] ?? "",
      section: data['section'],
      room: data['room'] ?? "",
      approved: data['approved'] ?? false,
      documents: data['documents'] ?? "",
    );
  }
}
