import 'package:flutter/material.dart';

import '../models/booking_entry.dart';
import '../models/booking_model.dart';
import '../models/cart_store.dart';
import '../resources/app_colors.dart';
import '../services/api_service.dart';
import '../services/database_service.dart';
import 'booking_done_screen.dart';

class PaymentScreen extends StatefulWidget {
  final int totalAmount;
  final List<String> serviceNames;
  final String vehicleName;
  final String appointment;

  const PaymentScreen({
    super.key,
    required this.totalAmount,
    required this.serviceNames,
    required this.vehicleName,
    required this.appointment,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  // Selected payment option index (0: UPI, 1: Card, 2: NetBanking, 3: COD)
  int selectedOption = 0;

  final List<Map<String, String>> paymentOptions = [
    {
      'title': 'Online UPI (GPay, PhonePe, Paytm)',
      'subtitle': 'Instant payment via UPI apps',
      'shortName': 'Online UPI',
    },
    {
      'title': 'Credit / Debit Card',
      'subtitle': 'Visa, Mastercard, RuPay & more',
      'shortName': 'Card',
    },
    {
      'title': 'Net Banking',
      'subtitle': 'All major Indian banks supported',
      'shortName': 'Net Banking',
    },
    {
      'title': 'Cash on Delivery (COD)',
      'subtitle': 'Pay cash at studio after service',
      'shortName': 'COD',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Select Payment Method',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dark Total Amount Payable Card
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Amount Payable',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '₹${widget.totalAmount}',
                        style: const TextStyle(
                          color: AppColors.primaryOrange,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Icon(
                    Icons.check,
                    color: Color(0xFF10B981),
                    size: 20,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.vehicleName,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.appointment,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.serviceNames.join(', '),
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Payment Options Section Title
            const Text(
              'Payment Options',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),

            // Payment Option Cards
            RadioGroup<int>(
              groupValue: selectedOption,
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    selectedOption = val;
                  });
                }
              },
              child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: paymentOptions.length,
              itemBuilder: (context, index) {
                final isSelected = selectedOption == index;
                final option = paymentOptions[index];

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedOption = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primaryOrange
                            : const Color(0xFFE2E8F0),
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        // Syllabus Unit-3: Input (Radio Button)
                        Radio<int>(
                          value: index,
                          activeColor: AppColors.primaryOrange,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          visualDensity: VisualDensity.compact,
                        ),
                        const SizedBox(width: 8),

                        // Title and Subtitle
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                option['title']!,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                option['subtitle']!,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            ),
          ],
        ),
      ),

      // Bottom Payment Action Bar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Selected Method',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    paymentOptions[selectedOption]['shortName']!,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),

              ElevatedButton(
                onPressed: () async {
                  final bookingId =
                      'CCC-${DateTime.now().millisecondsSinceEpoch % 1000000}';
                  final payMethod =
                      paymentOptions[selectedOption]['shortName']!;
                  final statusStr =
                      selectedOption == 3 ? 'UPCOMING' : 'IN PROGRESS';

                  // 1. In-memory storage for immediate local UI sync
                  BookingEntries.add(
                    BookingEntry(
                      id: bookingId,
                      services: widget.serviceNames,
                      studio: 'Creation Car Care Studio, Rajkot',
                      vehicle: widget.vehicleName,
                      appointment: widget.appointment,
                      amount: widget.totalAmount,
                      paymentMethod: payMethod,
                      status: statusStr,
                    ),
                  );

                  // 2. Syllabus Unit-6: Save Booking into Firebase Firestore
                  final apptParts = widget.appointment.split(' at ');
                  final cleanDate = apptParts.first.trim();
                  final cleanTime = apptParts.length > 1
                      ? apptParts.last.trim()
                      : (widget.appointment.contains(',')
                          ? widget.appointment.split(',').last.trim()
                          : '10:30 AM');
                  final firestoreBooking = BookingModel(
                    bookingId: bookingId,
                    customerName: DatabaseService.instance.currentUser.name,
                    serviceName: widget.serviceNames.join(', '),
                    vehicleName: widget.vehicleName,
                    vehicleRegNo: widget.vehicleName.contains('•')
                        ? widget.vehicleName.split('•').last.trim()
                        : 'GJ 03 AB 1234',
                    scheduledDate: cleanDate,
                    scheduledTime: cleanTime,
                    totalAmount: widget.totalAmount.toDouble(),
                    status: selectedOption == 3
                        ? 'Booking Confirmed'
                        : 'Work in Progress',
                    paymentMethod: payMethod,
                    isPaid: selectedOption != 3,
                  );

                  try {
                    await DatabaseService.instance
                        .createBooking(firestoreBooking);
                  } catch (e) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Booking could not save to Firebase (check Firestore Rules): $e',
                        ),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  // 3. Syllabus Unit-6: Trigger REST API verification call
                  ApiService.instance.verifyPaymentTransaction(
                    bookingId: bookingId,
                    amount: widget.totalAmount.toDouble(),
                    paymentMode: payMethod,
                  );

                  CartStore.instance.clear();
                  if (!context.mounted) return;
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookingDoneScreen(
                        totalAmount: widget.totalAmount,
                        serviceNames: widget.serviceNames,
                        vehicleName: widget.vehicleName,
                        appointment: widget.appointment,
                        paymentMethod: payMethod,
                        bookingId: bookingId,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryOrange,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  selectedOption == 3
                      ? 'CONFIRM BOOKING'
                      : 'PAY ₹${widget.totalAmount} NOW',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}