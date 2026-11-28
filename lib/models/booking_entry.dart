import 'booking_model.dart';

class BookingEntry {
  final String id;
  final List<String> services;
  final String studio;
  final String vehicle;
  String appointment;
  final int amount;
  final String paymentMethod;
  String status;
  bool reviewed;
  int rating;

  BookingEntry({
    required this.id,
    required this.services,
    required this.studio,
    required this.vehicle,
    required this.appointment,
    required this.amount,
    required this.paymentMethod,
    required this.status,
    this.reviewed = false,
    this.rating = 0,
  });

  factory BookingEntry.fromBookingModel(BookingModel model) {
    final normalized = _normalizeStatus(model.status);
    final svcList = model.serviceName
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    final appt = model.scheduledTime.isNotEmpty &&
            !model.scheduledDate.contains(model.scheduledTime)
        ? '${model.scheduledDate}, ${model.scheduledTime}'
        : model.scheduledDate;

    return BookingEntry(
      id: model.bookingId,
      services: svcList.isEmpty ? [model.serviceName] : svcList,
      studio: model.studio,
      vehicle: '${model.vehicleName} • ${model.vehicleRegNo}',
      appointment: appt,
      amount: model.totalAmount.round(),
      paymentMethod: model.paymentMethod,
      status: normalized,
      reviewed: model.reviewed,
      rating: model.rating,
    );
  }

  static String _normalizeStatus(String raw) {
    final s = raw.toLowerCase();
    if (s.contains('cancel')) return 'CANCELLED';
    if (s.contains('complete')) return 'COMPLETED';
    if (s.contains('progress') ||
        s.contains('reached') ||
        s.contains('quality') ||
        s.contains('ready')) {
      return 'IN PROGRESS';
    }
    return 'UPCOMING';
  }

  bool get isHistory => status == 'COMPLETED' || status == 'CANCELLED';
}

class BookingEntries {
  static final List<BookingEntry> all = [
    BookingEntry(
      id: 'CCC-849206',
      services: ['Car Aroma Therapy', 'Windshield Scratch'],
      studio: 'Creation Car Care Studio, Rajkot',
      vehicle: 'Hyundai Creta • GJ 03 AB 1234',
      appointment: '11 August 2026, 10:30 AM',
      amount: 4399,
      paymentMethod: 'Online UPI',
      status: 'IN PROGRESS',
    ),
    BookingEntry(
      id: 'CCC-902311',
      services: ['Ceramic Top Shield over PPF'],
      studio: 'Creation Car Care Studio, Rajkot',
      vehicle: 'Hyundai Creta • GJ 03 AB 1234',
      appointment: '18 August 2026, 01:00 PM',
      amount: 6000,
      paymentMethod: 'Card',
      status: 'UPCOMING',
    ),
    BookingEntry(
      id: 'CCC-831102',
      services: ['Advanced Ceramic Coating'],
      studio: 'Creation Car Care Studio, Rajkot',
      vehicle: 'Hyundai Creta • GJ 03 AB 1234',
      appointment: '25 July 2026',
      amount: 14999,
      paymentMethod: 'Online UPI',
      status: 'COMPLETED',
    ),
    BookingEntry(
      id: 'CCC-721094',
      services: ['Interior Detailing Package'],
      studio: 'Creation Car Care Studio, Rajkot',
      vehicle: 'Hyundai Creta • GJ 03 AB 1234',
      appointment: '10 July 2026',
      amount: 6500,
      paymentMethod: 'Online UPI',
      status: 'COMPLETED',
      reviewed: true,
      rating: 4,
    ),
  ];

  static void add(BookingEntry booking) {
    all.removeWhere((item) => item.id == booking.id);
    all.insert(0, booking);
  }
}
