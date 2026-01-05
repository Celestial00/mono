class ComplaintModel {
  String id;
  String senderName;
  String senderRollNumber;
  String title;
  String status;
  String message;

  ComplaintModel({
    required this.id,
    required this.senderName,
    required this.senderRollNumber,
    required this.message,
    required this.status,
    required this.title,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "senderName": senderName,
      "senderRollNumber": senderRollNumber,
      "title": title,
      "status": status,
      "message": message,
    };
  }

  factory ComplaintModel.fromDoc(String id, Map<String, dynamic>? data) {
    if (data == null) {
      throw ArgumentError("Data is null");
    }

    return ComplaintModel(
      id: id,
      senderName: data["senderName"],
      senderRollNumber: data["senderRollNumber"],
      message: data["message"],
      status: data['status'],
      title: data["title"],
    );
  }
}
