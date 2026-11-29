# Creation Car Care

A Flutter & Firebase Cloud Firestore mobile application for **Creation Car Care** detailing studio — supporting customer service browsing, vehicle management, slot booking, live tracking, GST invoices, and an Admin Portal with real-time CRUD.

## Contributors
- **Limbasiya Dev** (`24SOECE11069`)
- **Patal Dipak** (`24SOECE11076`)

## Key Features
- **Customer Portal:** Email/phone authentication, vehicle CRUD (`Car` / `Bike`), service search & price filters, wishlist, cart with promo coupons, slot booking & live 5-stage tracking, reschedule/cancel, 1–5 star ratings, GST invoice view, and live REST API car care tips.
- **Admin Portal:** Live revenue & booking metrics dashboard, booking status updates, service & category CRUD, promo offer CRUD (`Manage Offers & Promos`), user management (block/delete), and studio hours control.

## Active Winter 2026–27 Offers
| Coupon Code | Offer Title | Discount | Validity |
| --- | --- | --- | --- |
| `WINTER25` | Winter Car Care Fest | 25% OFF | 29 Nov 2026 – 31 Jan 2027 |
| `WINTERPPF30` | Winter Frost & PPF Shield | 30% OFF | 29 Nov 2026 – 31 Jan 2027 |
| `WINTERGLOW15` | Winter Dew Foam Wash | 15% OFF | 29 Nov 2026 – 28 Feb 2027 |

## Removing or Updating Offers in Database
- **Admin Panel:** Open *Admin Dashboard → Offers*, tap the **Delete** icon to permanently delete an offer from Cloud Firestore (`offers` collection), or toggle the switch **OFF** to hide it without deleting.
- **Firebase Console:** Open Cloud Firestore → `offers` collection and delete individual offer documents directly.
