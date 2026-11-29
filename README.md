# Creation Car Care

A Flutter & Firebase Cloud Firestore mobile application for **Creation Car Care** detailing studio — supporting customer service browsing, vehicle management, slot booking, live tracking, GST invoices, and an Admin Portal with real-time CRUD.

## Contributors
- **Limbasiya Dev** (`24SOECE11069`)
- **Patal Dipak** (`24SOECE11076`)

## Technology Stack
- **Frontend:** Flutter (Dart, Material 3)
- **Backend & Database:** Firebase Core & Cloud Firestore (`services`, `bookings`, `offers`, `users`, `vehicles`, `categories`)
- **Networking:** `http` package for REST API car care tips & booking payment verification
- **State & Storage:** Reactive `ChangeNotifier` stores (`CartStore`, `WishlistStore`) + real-time Firestore `StreamBuilder` feeds

## Project Structure
- `lib/screens/` — Customer UI screens (Splash, Welcome, Auth, Home, Services, Cart, Slot Selection, Payment, Live Bookings/Tracking, GST Invoice, Vehicles, Profile, Wishlist)
- `lib/admin/` — Studio Admin Portal (Dashboard, Manage Bookings, Manage Services & Categories, Manage Offers, Add Offer, Manage Users)
- `lib/models/` — Data models (`BookingModel`, `ServiceModel`, `OfferModel`, `UserModel`, `VehicleModel`, `CategoryModel`) and reactive stores (`CartStore`, `WishlistStore`)
- `lib/services/` — Cloud Firestore CRUD & seasonal migration (`DatabaseService`) and REST API integration (`ApiService`)
- `lib/controls/` & `lib/resources/` — Reusable UI cards, bottom navigation, theme colors, constants, and strings
- `test/` — Widget and unit tests (`widget_test.dart`, `auth_validation_test.dart`, `models_and_cart_test.dart`, etc.)

## Active Winter 2026–27 Offers
| Coupon Code | Offer Title | Discount | Validity |
| --- | --- | --- | --- |
| `WINTER25` | Winter Car Care Fest | 25% OFF | 29 Nov 2026 – 31 Jan 2027 |
| `WINTERPPF30` | Winter Frost & PPF Shield | 30% OFF | 29 Nov 2026 – 31 Jan 2027 |
| `WINTERGLOW15` | Winter Dew Foam Wash | 15% OFF | 29 Nov 2026 – 28 Feb 2027 |

## Removing or Updating Offers in Database
- **Admin Panel:** Open *Admin Dashboard → Offers*, tap the **Delete** icon to permanently delete an offer from Cloud Firestore (`offers` collection), or toggle the switch **OFF** to hide it without deleting.
- **Firebase Console:** Open Cloud Firestore → `offers` collection and delete individual offer documents directly.

## Running Locally
```bash
flutter pub get
flutter test
flutter run
```
