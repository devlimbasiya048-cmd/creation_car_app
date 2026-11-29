import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../models/booking_model.dart';
import '../models/category_model.dart';
import '../models/offer_model.dart';
import '../models/service_model.dart';
import '../models/user_model.dart';
import '../models/vehicle_model.dart';

/// Syllabus Topic: CE935 Unit-6 (Database Connectivity)
/// Handles Firebase Firestore Database Connectivity, Data Storage,
/// and Real-Time Data Retrieval (Full CRUD across Services, Bookings,
/// Offers, Users, Vehicles, and Categories).
class DatabaseService {
  DatabaseService._internal();
  static final DatabaseService instance = DatabaseService._internal();

  FirebaseFirestore get _firestore => FirebaseFirestore.instance;

  /// Active signed-in customer profile cached in memory and synced to Firestore
  final ValueNotifier<UserModel> currentUserNotifier = ValueNotifier<UserModel>(
    const UserModel(
      id: 'usr_001',
      name: 'Dev Limbasiya',
      email: 'dev.limbasiya@example.com',
      phone: '9876543210',
      totalBookings: 3,
      totalSpent: 25398.0,
    ),
  );

  UserModel get currentUser => currentUserNotifier.value;

  // Collection References
  CollectionReference<Map<String, dynamic>> get _servicesRef =>
      _firestore.collection('services');

  CollectionReference<Map<String, dynamic>> get _bookingsRef =>
      _firestore.collection('bookings');

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _firestore.collection('users');

  CollectionReference<Map<String, dynamic>> get _offersRef =>
      _firestore.collection('offers');

  CollectionReference<Map<String, dynamic>> get _vehiclesRef =>
      _firestore.collection('vehicles');

  CollectionReference<Map<String, dynamic>> get _categoriesRef =>
      _firestore.collection('categories');

  // ==========================================
  // 1. SERVICES (CRUD)
  // ==========================================

  /// Real-time stream of services with optional category filtering
  Stream<List<ServiceModel>> getServicesStream({String? category}) {
    try {
      Query<Map<String, dynamic>> query = _servicesRef;
      if (category != null && category.isNotEmpty && category != 'All') {
        query = query.where('category', isEqualTo: category);
      }

      return query.snapshots().map((snapshot) {
        if (snapshot.docs.isEmpty) {
          return _filterDefaultServices(category);
        }
        return snapshot.docs.map((doc) {
          final data = Map<String, dynamic>.from(doc.data());
          if (!data.containsKey('id') || (data['id'] as String).isEmpty) {
            data['id'] = doc.id;
          }
          return ServiceModel.fromMap(data);
        }).toList();
      }).handleError((error) {
        debugPrint('Firestore getServicesStream error: $error');
        return _filterDefaultServices(category);
      });
    } catch (e) {
      debugPrint('Firestore initialization error in getServicesStream: $e');
      return Stream.value(_filterDefaultServices(category));
    }
  }

  /// Create a new service in Firestore
  Future<void> addService(ServiceModel service) async {
    try {
      final docId = service.id.isNotEmpty
          ? service.id
          : 'svc_${DateTime.now().millisecondsSinceEpoch}';

      final serviceMap = service.toMap();
      serviceMap['id'] = docId;

      await _servicesRef.doc(docId).set(serviceMap, SetOptions(merge: true));
      debugPrint('Successfully added service to Firestore: $docId');
    } catch (e) {
      debugPrint('Error adding service to Firestore: $e');
      rethrow;
    }
  }

  /// Update an existing service in Firestore
  Future<void> updateService(ServiceModel service) async {
    try {
      final docId = service.id.isNotEmpty
          ? service.id
          : service.name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-');
      final map = service.toMap();
      map['id'] = docId;
      await _servicesRef.doc(docId).set(map, SetOptions(merge: true));
      debugPrint('Successfully updated service in Firestore: $docId');
    } catch (e) {
      debugPrint('Error updating service in Firestore: $e');
      rethrow;
    }
  }

  /// Toggle service active status
  Future<void> toggleServiceStatus(String serviceId, bool isActive) async {
    try {
      await _servicesRef
          .doc(serviceId)
          .set({'isActive': isActive}, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Error toggling service status: $e');
      rethrow;
    }
  }

  /// Delete a service from Firestore
  Future<void> deleteService(String serviceId) async {
    try {
      await _servicesRef.doc(serviceId).delete();
      debugPrint('Successfully deleted service from Firestore: $serviceId');
    } catch (e) {
      debugPrint('Error deleting service from Firestore: $e');
      rethrow;
    }
  }

  // ==========================================
  // 2. BOOKINGS (CRUD)
  // ==========================================

  /// Real-time stream of all bookings (for Customer & Admin)
  Stream<List<BookingModel>> getBookingsStream({String? status}) {
    try {
      Query<Map<String, dynamic>> query = _bookingsRef;
      if (status != null && status.isNotEmpty && status != 'All') {
        query = query.where('status', isEqualTo: status);
      }

      return query.snapshots().map((snapshot) {
        if (snapshot.docs.isEmpty) {
          return _defaultBookings;
        }
        return snapshot.docs.map((doc) {
          final data = Map<String, dynamic>.from(doc.data());
          if (!data.containsKey('bookingId') ||
              (data['bookingId'] as String).isEmpty) {
            data['bookingId'] = doc.id;
          }
          return BookingModel.fromMap(data);
        }).toList();
      }).handleError((error) {
        debugPrint('Firestore getBookingsStream error: $error');
        return _defaultBookings;
      });
    } catch (e) {
      debugPrint('Firestore initialization error in getBookingsStream: $e');
      return Stream.value(_defaultBookings);
    }
  }

  /// Create a new booking in Firestore
  Future<String> createBooking(BookingModel booking) async {
    try {
      final id = booking.bookingId.isNotEmpty
          ? booking.bookingId
          : 'CCC-${DateTime.now().millisecondsSinceEpoch % 1000000}';

      final bookingMap = booking.toMap();
      bookingMap['bookingId'] = id;

      await _bookingsRef.doc(id).set(bookingMap, SetOptions(merge: true));
      debugPrint('Successfully created booking in Firestore: $id');
      return id;
    } catch (e) {
      debugPrint('Error creating booking in Firestore: $e');
      rethrow;
    }
  }

  /// Update booking status in Firestore
  Future<void> updateBookingStatus(String bookingId, String newStatus) async {
    try {
      await _bookingsRef
          .doc(bookingId)
          .set({'status': newStatus}, SetOptions(merge: true));
      debugPrint('Updated booking $bookingId status to: $newStatus');
    } catch (e) {
      debugPrint('Error updating booking status: $e');
      rethrow;
    }
  }

  /// Reschedule booking date & time in Firestore
  Future<void> rescheduleBooking(
    String bookingId,
    String scheduledDate,
    String scheduledTime,
  ) async {
    try {
      await _bookingsRef.doc(bookingId).set({
        'scheduledDate': scheduledDate,
        'scheduledTime': scheduledTime,
        'status': 'Booking Confirmed',
      }, SetOptions(merge: true));
      debugPrint('Rescheduled booking $bookingId in Firestore');
    } catch (e) {
      debugPrint('Error rescheduling booking: $e');
    }
  }

  /// Save customer rating for a completed booking in Firestore
  Future<void> rateBooking(String bookingId, int rating) async {
    try {
      await _bookingsRef.doc(bookingId).set({
        'rating': rating,
        'reviewed': true,
      }, SetOptions(merge: true));
      debugPrint('Rated booking $bookingId: $rating stars');
    } catch (e) {
      debugPrint('Error rating booking: $e');
    }
  }

  /// Delete a booking document from Firestore
  Future<void> deleteBooking(String bookingId) async {
    try {
      await _bookingsRef.doc(bookingId).delete();
      debugPrint('Deleted booking $bookingId from Firestore');
    } catch (e) {
      debugPrint('Error deleting booking: $e');
    }
  }

  // ==========================================
  // 3. USERS (CRUD)
  // ==========================================

  /// Real-time stream of users for Admin dashboard
  Stream<List<UserModel>> getUsersStream() {
    try {
      return _usersRef.snapshots().map((snapshot) {
        if (snapshot.docs.isEmpty) {
          return _defaultUsers;
        }
        return snapshot.docs.map((doc) {
          final data = Map<String, dynamic>.from(doc.data());
          if (!data.containsKey('id') || (data['id'] as String).isEmpty) {
            data['id'] = doc.id;
          }
          return UserModel.fromMap(data);
        }).toList();
      }).handleError((error) {
        debugPrint('Firestore getUsersStream error: $error');
        return _defaultUsers;
      });
    } catch (e) {
      return Stream.value(_defaultUsers);
    }
  }

  /// Save or update user profile in Firestore & update active local session
  Future<void> saveUser(UserModel user, {bool setAsCurrent = false}) async {
    if (setAsCurrent) {
      currentUserNotifier.value = user;
    }
    try {
      await _usersRef.doc(user.id).set(user.toMap(), SetOptions(merge: true));
      debugPrint('Saved user ${user.id} in Firestore');
    } catch (e) {
      debugPrint('Error saving user in Firestore: $e');
    }
  }

  /// Block or unblock a customer in Firestore
  Future<void> toggleUserBlocked(String userId, bool isBlocked) async {
    try {
      await _usersRef
          .doc(userId)
          .set({'isBlocked': isBlocked}, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Error toggling user block status: $e');
    }
  }

  /// Delete user from Firestore
  Future<void> deleteUser(String userId) async {
    try {
      await _usersRef.doc(userId).delete();
    } catch (e) {
      debugPrint('Error deleting user: $e');
    }
  }

  /// Look up user by email or mobile and cache as currentUser
  Future<UserModel?> loginUserByContact(String contact) async {
    final trimmed = contact.trim();
    try {
      final byEmail =
          await _usersRef.where('email', isEqualTo: trimmed).limit(1).get();
      if (byEmail.docs.isNotEmpty) {
        final data = Map<String, dynamic>.from(byEmail.docs.first.data());
        data['id'] = data['id'] ?? byEmail.docs.first.id;
        final user = UserModel.fromMap(data);
        currentUserNotifier.value = user;
        return user;
      }
      final byPhone =
          await _usersRef.where('phone', isEqualTo: trimmed).limit(1).get();
      if (byPhone.docs.isNotEmpty) {
        final data = Map<String, dynamic>.from(byPhone.docs.first.data());
        data['id'] = data['id'] ?? byPhone.docs.first.id;
        final user = UserModel.fromMap(data);
        currentUserNotifier.value = user;
        return user;
      }
    } catch (e) {
      debugPrint('Firestore loginUserByContact fallback: $e');
    }
    return null;
  }

  // ==========================================
  // 4. OFFERS / PROMOS (CRUD)
  // ==========================================

  Stream<List<OfferModel>> getOffersStream() {
    try {
      return _offersRef.snapshots().map((snapshot) {
        if (snapshot.docs.isEmpty) {
          return _defaultOffers;
        }
        return snapshot.docs.map((doc) {
          final data = Map<String, dynamic>.from(doc.data());
          if (!data.containsKey('id') || (data['id'] as String).isEmpty) {
            data['id'] = doc.id;
          }
          return OfferModel.fromMap(data);
        }).toList();
      }).handleError((error) {
        debugPrint('Firestore getOffersStream error: $error');
        return _defaultOffers;
      });
    } catch (e) {
      return Stream.value(_defaultOffers);
    }
  }

  Future<void> addOffer(OfferModel offer) async {
    try {
      final docId = offer.id.isNotEmpty
          ? offer.id
          : 'off_${DateTime.now().millisecondsSinceEpoch}';
      final map = offer.toMap();
      map['id'] = docId;
      await _offersRef.doc(docId).set(map, SetOptions(merge: true));
      debugPrint('Successfully added offer: $docId');
    } catch (e) {
      debugPrint('Error adding offer: $e');
    }
  }

  Future<void> updateOffer(OfferModel offer) async {
    try {
      await _offersRef.doc(offer.id).set(offer.toMap(), SetOptions(merge: true));
      debugPrint('Successfully updated offer: ${offer.id}');
    } catch (e) {
      debugPrint('Error updating offer: $e');
    }
  }

  Future<void> deleteOffer(String offerId) async {
    try {
      await _offersRef.doc(offerId).delete();
      debugPrint('Successfully deleted offer: $offerId');
    } catch (e) {
      debugPrint('Error deleting offer: $e');
    }
  }

  Future<void> toggleOfferStatus(String offerId, bool isActive) async {
    try {
      await _offersRef
          .doc(offerId)
          .set({'isActive': isActive}, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Error toggling offer status: $e');
    }
  }

  // ==========================================
  // 5. VEHICLES (CRUD)
  // ==========================================

  Stream<List<VehicleModel>> getVehiclesStream() {
    try {
      return _vehiclesRef.snapshots().map((snapshot) {
        if (snapshot.docs.isEmpty) {
          return _defaultVehicles;
        }
        return snapshot.docs.map((doc) {
          final data = Map<String, dynamic>.from(doc.data());
          if (!data.containsKey('id') || (data['id'] as String).isEmpty) {
            data['id'] = doc.id;
          }
          return VehicleModel.fromMap(data);
        }).toList();
      }).handleError((error) {
        debugPrint('Firestore getVehiclesStream error: $error');
        return _defaultVehicles;
      });
    } catch (e) {
      return Stream.value(_defaultVehicles);
    }
  }

  Future<void> addVehicle(VehicleModel vehicle) async {
    try {
      final docId = vehicle.id.isNotEmpty
          ? vehicle.id
          : 'veh_${DateTime.now().millisecondsSinceEpoch}';
      final map = vehicle.toMap();
      map['id'] = docId;
      await _vehiclesRef.doc(docId).set(map, SetOptions(merge: true));
      debugPrint('Successfully added vehicle: $docId');
    } catch (e) {
      debugPrint('Error adding vehicle: $e');
    }
  }

  Future<void> updateVehicle(VehicleModel vehicle) async {
    try {
      await _vehiclesRef
          .doc(vehicle.id)
          .set(vehicle.toMap(), SetOptions(merge: true));
      debugPrint('Successfully updated vehicle: ${vehicle.id}');
    } catch (e) {
      debugPrint('Error updating vehicle: $e');
    }
  }

  Future<void> deleteVehicle(String vehicleId) async {
    try {
      await _vehiclesRef.doc(vehicleId).delete();
      debugPrint('Successfully deleted vehicle: $vehicleId');
    } catch (e) {
      debugPrint('Error deleting vehicle: $e');
    }
  }

  // ==========================================
  // 6. CATEGORIES (CRUD)
  // ==========================================

  Stream<List<CategoryModel>> getCategoriesStream() {
    try {
      return _categoriesRef.snapshots().map((snapshot) {
        if (snapshot.docs.isEmpty) {
          return _defaultCategories;
        }
        return snapshot.docs.map((doc) {
          final data = Map<String, dynamic>.from(doc.data());
          if (!data.containsKey('id') || (data['id'] as String).isEmpty) {
            data['id'] = doc.id;
          }
          return CategoryModel.fromMap(data);
        }).toList();
      }).handleError((error) {
        debugPrint('Firestore getCategoriesStream error: $error');
        return _defaultCategories;
      });
    } catch (e) {
      return Stream.value(_defaultCategories);
    }
  }

  Future<void> addCategory(CategoryModel category) async {
    try {
      final docId = category.id.isNotEmpty
          ? category.id
          : 'cat_${DateTime.now().millisecondsSinceEpoch}';
      final map = category.toMap();
      map['id'] = docId;
      await _categoriesRef.doc(docId).set(map, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Error adding category: $e');
    }
  }

  Future<void> toggleCategoryStatus(String categoryId, bool isActive) async {
    try {
      await _categoriesRef
          .doc(categoryId)
          .set({'isActive': isActive}, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Error toggling category status: $e');
    }
  }

  Future<void> deleteCategory(String categoryId) async {
    try {
      await _categoriesRef.doc(categoryId).delete();
    } catch (e) {
      debugPrint('Error deleting category: $e');
    }
  }

  // ==========================================
  // 7. DATABASE AUTO-SEEDING (Initial Setup)
  // ==========================================

  /// Seeds default records into each empty Firestore collection individually
  /// so partial databases are also completed automatically.
  Future<void> seedDefaultDataIfEmpty() async {
    try {
      final batch = _firestore.batch();
      bool hasWrites = false;

      if ((await _servicesRef.limit(1).get()).docs.isEmpty) {
        for (final service in _defaultServices) {
          batch.set(_servicesRef.doc(service.id), service.toMap());
        }
        hasWrites = true;
      }
      if ((await _bookingsRef.limit(1).get()).docs.isEmpty) {
        for (final booking in _defaultBookings) {
          batch.set(_bookingsRef.doc(booking.bookingId), booking.toMap());
        }
        hasWrites = true;
      }
      if ((await _usersRef.limit(1).get()).docs.isEmpty) {
        for (final user in _defaultUsers) {
          batch.set(_usersRef.doc(user.id), user.toMap());
        }
        hasWrites = true;
      }
      final offerMigrationRef = _firestore
          .collection('app_config')
          .doc('winter_2026_offers_reset');
      final migrationDoc = await offerMigrationRef.get();
      if (!migrationDoc.exists) {
        final existingOffers = await _offersRef.get();
        for (final doc in existingOffers.docs) {
          batch.delete(doc.reference);
        }
        for (final offer in _defaultOffers) {
          batch.set(_offersRef.doc(offer.id), offer.toMap());
        }
        batch.set(offerMigrationRef, {
          'migratedAt': FieldValue.serverTimestamp(),
          'season': 'Winter 2026',
        });
        hasWrites = true;
      } else if ((await _offersRef.limit(1).get()).docs.isEmpty) {
        for (final offer in _defaultOffers) {
          batch.set(_offersRef.doc(offer.id), offer.toMap());
        }
        hasWrites = true;
      }
      if ((await _vehiclesRef.limit(1).get()).docs.isEmpty) {
        for (final vehicle in _defaultVehicles) {
          batch.set(_vehiclesRef.doc(vehicle.id), vehicle.toMap());
        }
        hasWrites = true;
      }
      if ((await _categoriesRef.limit(1).get()).docs.isEmpty) {
        for (final category in _defaultCategories) {
          batch.set(_categoriesRef.doc(category.id), category.toMap());
        }
        hasWrites = true;
      }

      if (hasWrites) {
        await batch.commit();
        debugPrint('Firestore initial data successfully seeded!');
      }
    } catch (e) {
      debugPrint('Firestore auto-seed skipped or encountered error: $e');
    }
  }

  // ==========================================
  // DEFAULT IN-MEMORY DATA (Fallback & Seeding)
  // ==========================================

  List<ServiceModel> _filterDefaultServices(String? category) {
    if (category == null || category.isEmpty || category == 'All') {
      return _defaultServices;
    }
    return _defaultServices
        .where((s) => s.category.toLowerCase().contains(category.toLowerCase()))
        .toList();
  }

  static const List<ServiceModel> _defaultServices = [
    ServiceModel(
      id: 'car-aroma-therapy-basic',
      name: 'Car aroma therapy - Basic',
      category: 'Correction',
      price: 599.0,
      durationMinutes: 60,
      rating: 4.0,
      reviewsCount: 45,
      description: 'PROTECTS FROM BACTERIA & CLEANS SEATS',
      whatsIncluded: [
        'Complete vacuum cleaning of interior',
        'Aroma therapy steam sanitization',
        'Dashboard & door trim polish',
      ],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: '1 Month',
      imagePath: 'assets/services/aroma_therapy.jpg',
    ),
    ServiceModel(
      id: 'salt-water-stain-removal',
      name: 'Salt water stain removal treatment',
      category: 'Correction',
      price: 2700.0,
      durationMinutes: 90,
      rating: 4.0,
      reviewsCount: 32,
      description: 'REMOVES HARD WATER STAINS FROM BODY & GLASS',
      whatsIncluded: [
        'Acid-free mineral stain dissolution',
        'Glass rubbing compound',
        'Protective sealant layer',
      ],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: '3 Months',
      imagePath: 'assets/services/stain_removal.jpg',
    ),
    ServiceModel(
      id: 'windshield-scratch-remover',
      name: 'Windshield Scratch Remover',
      category: 'Correction',
      price: 3800.0,
      durationMinutes: 150,
      rating: 4.2,
      reviewsCount: 28,
      description: 'RESTORES CLARITY & REMOVES DEEP SCRATCHES',
      whatsIncluded: [
        'Cerium oxide glass polishing',
        'Wiper blade mark removal',
        'Hydrophobic rain treatment',
      ],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: '6 Months',
      imagePath: 'assets/services/windshield_scratch.jpg',
    ),
    ServiceModel(
      id: 'full-body-ppf-protection',
      name: 'Full Body PPF Protection',
      category: 'Protection (PPF)',
      price: 45000.0,
      durationMinutes: 2880,
      rating: 4.9,
      reviewsCount: 112,
      description: 'ULTIMATE SCRATCH & CHIP SHIELD WITH SELF-HEALING',
      whatsIncluded: [
        '190 Micron TPU Self-Healing Film',
        'Full exterior coverage (Bumper, Hood, Doors)',
        'Hydrophobic top coat infusion',
        'Free 1st annual maintenance inspection',
      ],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: '5 Years Warranty',
      imagePath: 'assets/services/full_ppf.jpg',
    ),
    ServiceModel(
      id: 'bumper-scratch-ppf-guard',
      name: 'Bumper Scratch PPF Guard',
      category: 'Protection (PPF)',
      price: 7999.0,
      durationMinutes: 180,
      rating: 4.6,
      reviewsCount: 64,
      description: 'PROTECTS FRONT & REAR HIGH-IMPACT CORNERS',
      whatsIncluded: [
        'Front and rear bumper corners covered',
        'High-gloss self-healing TPU material',
        'Precision plotter cut for exact fit',
      ],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: '3 Years Warranty',
      imagePath: 'assets/services/bumper_ppf.jpg',
    ),
    ServiceModel(
      id: 'headlight-taillight-ppf',
      name: 'Headlight & Taillight PPF',
      category: 'Protection (PPF)',
      price: 2499.0,
      durationMinutes: 60,
      rating: 4.8,
      reviewsCount: 89,
      description: 'PREVENTS YELLOWING & STONE CHIP DAMAGE',
      whatsIncluded: [
        'Both headlights & taillights wrapping',
        'UV ray resistant smoked or clear film',
        'Enhances light transparency',
      ],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: '2 Years Warranty',
      imagePath: 'assets/services/headlight_ppf.jpg',
    ),
    ServiceModel(
      id: '9h-ceramic-coating-shield',
      name: '9H Ceramic Coating Shield',
      category: 'Ceramic Coating',
      price: 14999.0,
      durationMinutes: 360,
      rating: 4.9,
      reviewsCount: 88,
      description: 'HIGH GLOSS MIRROR FINISH & 9H HARDNESS SHIELD',
      whatsIncluded: [
        'Full paint de-contamination & clay bar',
        'Two-stage paint correction polish',
        '9H ceramic nanotech hydrophobic coat',
        'Free 6-month inspection & maintenance',
      ],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: '3 Years Warranty',
      imagePath: 'assets/services/nano_ceramic.jpg',
    ),
    ServiceModel(
      id: 'ceramic-top-coat-over-ppf',
      name: 'Ceramic Top Coat (over PPF)',
      category: 'Ceramic Coating',
      price: 6000.0,
      durationMinutes: 180,
      rating: 4.7,
      reviewsCount: 41,
      description: 'BOOSTS WATER BEADING & GLOSS OVER PPF FILM',
      whatsIncluded: [
        'PPF film deep cleaning and prep',
        'Specialized elastic ceramic coating',
        'Enhanced self-cleaning hydrophobic effect',
      ],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: '1 Year Warranty',
      imagePath: 'assets/services/water_beading.jpg',
    ),
    ServiceModel(
      id: 'all-glass-ceramic-coating',
      name: 'All-Glass Ceramic Coating',
      category: 'Ceramic Coating',
      price: 3499.0,
      durationMinutes: 90,
      rating: 4.8,
      reviewsCount: 53,
      description: 'EXTREME RAIN REPELLENT FOR WINDSHIELDS & WINDOWS',
      whatsIncluded: [
        'Windshield, side windows & rear windshield',
        'Drastically improves night and rain visibility',
        'Wiper chatter reduction treatment',
      ],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: '1 Year Warranty',
      imagePath: 'assets/services/glass_coating.jpg',
    ),
    ServiceModel(
      id: 'deep-foam-wash-express-wax',
      name: 'Deep Foam Wash & Express Wax',
      category: 'Washing & Spa',
      price: 799.0,
      durationMinutes: 60,
      rating: 4.5,
      reviewsCount: 210,
      description: 'PH NEUTRAL SNOW FOAM WASH & LIQUID WAX GLOSS',
      whatsIncluded: [
        'High-pressure underbody and wheel arch wash',
        'Two-bucket scratch-safe snow foam wash',
        'Spray wax wipe-down for instant shine',
        'Tire dressing and interior cabin vacuum',
      ],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: 'Immediate Service',
      imagePath: 'assets/services/foam_wash.jpg',
    ),
    ServiceModel(
      id: 'underbody-anti-rust-coating',
      name: 'Underbody Anti-Rust Coating',
      category: 'Washing & Spa',
      price: 1999.0,
      durationMinutes: 120,
      rating: 4.7,
      reviewsCount: 94,
      description: 'PROTECTS CAR CHASSIS FROM MONSOON RUST & SALTS',
      whatsIncluded: [
        'Underbody degreasing and pressure wash',
        'Bitumen/rubberized anti-corrosion spray',
        'Silencer zinc heat-resistant coating',
      ],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: '2 Years Warranty',
      imagePath: 'assets/services/underbody_wash.jpg',
    ),
    ServiceModel(
      id: 'interior-deep-cleaning-spa',
      name: 'Interior Deep Cleaning Spa',
      category: 'Washing & Spa',
      price: 1899.0,
      durationMinutes: 120,
      rating: 4.6,
      reviewsCount: 77,
      description: 'COMPLETE UPHOLSTERY EXTRACTION & SANITIZATION',
      whatsIncluded: [
        'Seat fabric / leather foam shampooing',
        'Roof ceiling & carpet dirt extraction',
        'AC vent antibacterial steam cleaning',
      ],
      isActive: true,
      isWishlisted: false,
      warrantyPeriod: '3 Months',
      imagePath: 'assets/services/interior_spa.jpg',
    ),
  ];

  static const List<BookingModel> _defaultBookings = [
    BookingModel(
      bookingId: 'CCC-849206',
      customerName: 'Dev Limbasiya',
      serviceName: 'Aroma Therapy + Scratch Removal',
      vehicleName: 'Hyundai Creta',
      vehicleRegNo: 'GJ 03 AB 1234',
      scheduledDate: '11 August 2026',
      scheduledTime: '10:30 AM',
      totalAmount: 4399.0,
      status: 'Work in Progress',
      paymentMethod: 'Online UPI',
      isPaid: true,
    ),
    BookingModel(
      bookingId: 'CCC-902311',
      customerName: 'Rahul Patel',
      serviceName: 'Ceramic Top Shield over PPF',
      vehicleName: 'Honda City',
      vehicleRegNo: 'GJ 01 CD 5678',
      scheduledDate: '18 August 2026',
      scheduledTime: '01:00 PM',
      totalAmount: 6000.0,
      status: 'Booking Confirmed',
      paymentMethod: 'Cash on Delivery',
      isPaid: false,
    ),
    BookingModel(
      bookingId: 'CCC-831102',
      customerName: 'Amit Sharma',
      serviceName: '9H Ceramic Coating Shield',
      vehicleName: 'Kia Seltos',
      vehicleRegNo: 'GJ 03 XY 9999',
      scheduledDate: '25 July 2026',
      scheduledTime: '11:00 AM',
      totalAmount: 14999.0,
      status: 'Completed',
      paymentMethod: 'Online UPI',
      isPaid: true,
    ),
  ];

  static const List<UserModel> _defaultUsers = [
    UserModel(
      id: 'usr_001',
      name: 'Dev Limbasiya',
      email: 'dev.limbasiya@example.com',
      phone: '9876543210',
      totalBookings: 3,
      totalSpent: 25398.0,
    ),
    UserModel(
      id: 'usr_002',
      name: 'Rahul Patel',
      email: 'rahul.patel@example.com',
      phone: '9825012345',
      totalBookings: 1,
      totalSpent: 6000.0,
    ),
    UserModel(
      id: 'usr_003',
      name: 'Amit Sharma',
      email: 'amit.sharma@example.com',
      phone: '9428054321',
      totalBookings: 2,
      totalSpent: 3500.0,
    ),
  ];

  static const List<OfferModel> _defaultOffers = [
    OfferModel(
      id: 'winter_care25',
      title: 'Winter Car Care Fest',
      couponCode: 'WINTER25',
      discountPercentage: 25.0,
      description:
          'Special winter discount on Interior Steam Spa, Waxing & Teflon Coat',
      validUntil: '31 Jan 2027',
      isActive: true,
      applicableService: 'All Services',
    ),
    OfferModel(
      id: 'winter_ppf30',
      title: 'Winter Frost & PPF Shield',
      couponCode: 'WINTERPPF30',
      discountPercentage: 30.0,
      description:
          'Protect paint from winter fog, dew & UV on TPU PPF & 9H Ceramic Shield',
      validUntil: '31 Jan 2027',
      isActive: true,
      applicableService: 'PPF & Ceramic',
    ),
    OfferModel(
      id: 'winter_glow15',
      title: 'Winter Dew Foam Wash',
      couponCode: 'WINTERGLOW15',
      discountPercentage: 15.0,
      description:
          'Instant 15% winter savings on Premium Foam Wash & Gloss Detailing',
      validUntil: '28 Feb 2027',
      isActive: true,
      applicableService: 'Exterior Wash',
    ),
  ];

  static const List<VehicleModel> _defaultVehicles = [
    VehicleModel(
      id: 'veh_creta',
      type: 'Car',
      brand: 'Hyundai',
      model: 'Creta',
      registrationNumber: 'GJ 03 AB 1234',
      isPrimary: 'Yes',
      color: 'White',
    ),
    VehicleModel(
      id: 'veh_classic',
      type: 'Bike',
      brand: 'Royal Enfield',
      model: 'Classic',
      registrationNumber: 'GJ 03 XY 9876',
      isPrimary: 'No',
      color: 'Black',
    ),
  ];

  static const List<CategoryModel> _defaultCategories = [
    CategoryModel(
      id: 'cat_correction',
      name: 'Correction',
      description: 'Paint & Glass Scratch Correction Services',
      servicesCount: 3,
      isActive: true,
    ),
    CategoryModel(
      id: 'cat_ppf',
      name: 'Protection (PPF)',
      description: 'Self-healing TPU Paint Protection Films',
      servicesCount: 3,
      isActive: true,
    ),
    CategoryModel(
      id: 'cat_ceramic',
      name: 'Ceramic Coating',
      description: '9H Nano Ceramic & Hydrophobic Shield',
      servicesCount: 3,
      isActive: true,
    ),
    CategoryModel(
      id: 'cat_washing',
      name: 'Washing & Spa',
      description: 'Snow Foam Wash, Underbody & Interior Spa',
      servicesCount: 3,
      isActive: true,
    ),
  ];
}
