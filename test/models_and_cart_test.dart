import 'package:creation_car_car/models/booking_model.dart';
import 'package:creation_car_car/models/cart_store.dart';
import 'package:creation_car_car/models/offer_model.dart';
import 'package:creation_car_car/models/service_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BookingModel tests', () {
    test('round-trips map serialization and completion status', () {
      const booking = BookingModel(
        bookingId: 'CCC-1042',
        customerName: 'Dev Limbasiya',
        serviceName: 'Full Body TPU PPF',
        vehicleName: 'Hyundai Creta',
        vehicleRegNo: 'GJ 03 AB 1234',
        scheduledDate: '29 Nov 2026',
        scheduledTime: '10:30 AM',
        totalAmount: 45000,
        status: 'Completed',
        paymentMethod: 'UPI',
        isPaid: true,
        reviewed: true,
        rating: 5,
      );

      final parsed = BookingModel.fromMap(booking.toMap());
      expect(parsed.bookingId, 'CCC-1042');
      expect(parsed.totalAmount, 45000);
      expect(parsed.isPaid, isTrue);
      expect(parsed.rating, 5);
      expect(parsed.isCompletedOrCancelled, isTrue);

      const active = BookingModel(
        bookingId: 'CCC-1043',
        serviceName: 'Foam Wash',
        vehicleName: 'Honda City',
        vehicleRegNo: 'GJ 03 CD 5678',
        scheduledDate: '30 Nov 2026',
        scheduledTime: '11:30 AM',
        totalAmount: 599,
        status: 'Work in Progress',
        paymentMethod: 'Cash on Delivery',
        isPaid: false,
      );
      expect(active.isCompletedOrCancelled, isFalse);
    });
  });

  group('OfferModel & ServiceModel tests', () {
    test('serializes OfferModel and resolves ServiceModel images', () {
      const offer = OfferModel(
        id: 'winter_care25',
        title: 'Winter Car Care Fest',
        couponCode: 'WINTER25',
        discountPercentage: 25,
        description: 'Special winter discount',
        validUntil: '31 Jan 2027',
        isActive: true,
        applicableService: 'All Services',
      );
      final restored = OfferModel.fromMap(offer.toMap());
      expect(restored.couponCode, 'WINTER25');
      expect(restored.discountPercentage, 25);
      expect(restored.isActive, isTrue);

      const ppf = ServiceModel(
        id: 'svc_ppf',
        name: 'Full Body PPF Protection',
        category: 'Paint Protection (PPF)',
        price: 45000,
        durationMinutes: 360,
        rating: 4.9,
        reviewsCount: 42,
        description: 'Self-healing TPU film',
        whatsIncluded: ['Full body wrap'],
        isActive: true,
        isWishlisted: false,
        warrantyPeriod: '5 Years',
      );
      expect(ppf.resolvedImage, 'assets/services/full_ppf.jpg');
    });
  });

  group('CartStore coupon calculation tests', () {
    setUp(() {
      CartStore.instance.clear();
    });

    test('applies Winter 2026 coupons accurately', () {
      const wash = ServiceModel(
        id: 'svc_wash',
        name: 'Premium Foam Wash',
        category: 'Car Washing & Spa',
        price: 1000,
        durationMinutes: 45,
        rating: 4.8,
        reviewsCount: 25,
        description: 'Snow foam exterior wash',
        whatsIncluded: ['Snow foam'],
        isActive: true,
        isWishlisted: false,
        warrantyPeriod: 'N/A',
      );

      CartStore.instance.addService(wash);
      expect(CartStore.instance.rawTotal, 1000);

      CartStore.instance.applyCoupon('WINTER25');
      expect(CartStore.instance.discountAmount, 250);
      expect(CartStore.instance.totalAmount, 750);

      CartStore.instance.applyCoupon('WINTERPPF30');
      expect(CartStore.instance.discountAmount, 300);
      expect(CartStore.instance.totalAmount, 700);

      CartStore.instance.applyCoupon('WINTERGLOW15');
      expect(CartStore.instance.discountAmount, 150);
      expect(CartStore.instance.totalAmount, 850);

      CartStore.instance.removeCoupon();
      expect(CartStore.instance.discountAmount, 0);
      expect(CartStore.instance.totalAmount, 1000);
    });
  });
}
