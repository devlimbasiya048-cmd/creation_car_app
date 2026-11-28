class BookingModel {
  final String bookingId;
  final String customerName;
  final String serviceName;
  final String studio;
  final String vehicleName;
  final String vehicleRegNo;
  final String scheduledDate;
  final String scheduledTime;
  final double totalAmount;
  final String status; // 'Booking Confirmed', 'Vehicle Reached Studio', 'Work in Progress', 'Quality Check', 'Ready for Delivery', 'Completed', 'Cancelled'
  final String paymentMethod;
  final bool isPaid;
  final bool reviewed;
  final int rating;

  const BookingModel({
    required this.bookingId,
    this.customerName = 'Dev Limbasiya',
    required this.serviceName,
    this.studio = 'Creation Car Care Studio, Rajkot',
    required this.vehicleName,
    required this.vehicleRegNo,
    required this.scheduledDate,
    required this.scheduledTime,
    required this.totalAmount,
    required this.status,
    required this.paymentMethod,
    required this.isPaid,
    this.reviewed = false,
    this.rating = 0,
  });

  bool get isCompletedOrCancelled {
    final s = status.toLowerCase();
    return s.contains('completed') || s.contains('cancel');
  }

  factory BookingModel.fromMap(Map<String, dynamic> map) {
    return BookingModel(
      bookingId: map['bookingId'] as String? ?? '',
      customerName: map['customerName'] as String? ?? 'Dev Limbasiya',
      serviceName: map['serviceName'] as String? ?? '',
      studio: map['studio'] as String? ?? 'Creation Car Care Studio, Rajkot',
      vehicleName: map['vehicleName'] as String? ?? '',
      vehicleRegNo: map['vehicleRegNo'] as String? ?? '',
      scheduledDate: map['scheduledDate'] as String? ?? '',
      scheduledTime: map['scheduledTime'] as String? ?? '',
      totalAmount: (map['totalAmount'] as num?)?.toDouble() ?? 0.0,
      status: map['status'] as String? ?? 'Booking Confirmed',
      paymentMethod: map['paymentMethod'] as String? ?? '',
      isPaid: map['isPaid'] as bool? ?? false,
      reviewed: map['reviewed'] as bool? ?? false,
      rating: map['rating'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
        'bookingId': bookingId,
        'customerName': customerName,
        'serviceName': serviceName,
        'studio': studio,
        'vehicleName': vehicleName,
        'vehicleRegNo': vehicleRegNo,
        'scheduledDate': scheduledDate,
        'scheduledTime': scheduledTime,
        'totalAmount': totalAmount,
        'status': status,
        'paymentMethod': paymentMethod,
        'isPaid': isPaid,
        'reviewed': reviewed,
        'rating': rating,
      };
}
