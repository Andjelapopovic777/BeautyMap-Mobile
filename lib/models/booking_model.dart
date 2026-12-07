class BookingModel {
  final String? id;
  final String salonId;
  final String serviceId;
  final String userId;
  final DateTime bookingDate;
  final String timeSlotId;
  final String? note;
  final String status;

  const BookingModel({
    this.id,
    required this.salonId,
    required this.serviceId,
    required this.userId,
    required this.bookingDate,
    required this.timeSlotId,
    this.note,
    this.status = 'pending',
  });

  Map<String, dynamic> toJson() {
    return {
      'salonId': salonId,
      'serviceId': serviceId,
      'userId': userId,
      'bookingDate': bookingDate.toIso8601String(),
      'timeSlotId': timeSlotId,
      'note': note,
      'status': status,
    };
  }

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id']?.toString(),
      salonId: json['salonId'].toString(),
      serviceId: json['serviceId'].toString(),
      userId: json['userId'].toString(),
      bookingDate: DateTime.parse(json['bookingDate']),
      timeSlotId: json['timeSlotId'].toString(),
      note: json['note'],
      status: json['status'] ?? 'pending',
    );
  }
}
