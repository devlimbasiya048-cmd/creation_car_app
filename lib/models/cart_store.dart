import 'package:flutter/foundation.dart';

import 'service_model.dart';

class CartItem {
  final String id;
  final String name;
  final String studio;
  final int price;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.studio,
    required this.price,
    this.quantity = 1,
  });
}

/// Central Reactive Store for Cart Items & Applied Coupons
class CartStore extends ChangeNotifier {
  CartStore._();
  static final CartStore instance = CartStore._();

  final List<CartItem> _items = [
    CartItem(
      id: 'car-aroma-therapy-basic',
      name: 'Car aroma therapy - Basic',
      studio: 'Creation Car Care Studio',
      price: 599,
      quantity: 1,
    ),
  ];

  String? appliedCouponCode;
  double? _customDiscountPercentage;

  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  int get rawTotal => _items.fold(0, (sum, item) => sum + (item.price * item.quantity));

  int get discountAmount {
    if (_customDiscountPercentage != null && _customDiscountPercentage! > 0) {
      return (rawTotal * (_customDiscountPercentage! / 100.0)).round();
    }
    if (appliedCouponCode == 'WINTER25') {
      return (rawTotal * 0.25).round();
    }
    if (appliedCouponCode == 'NEWYEAR30') {
      return (rawTotal * 0.30).round();
    }
    if (appliedCouponCode == 'NAVRATRI20') {
      return (rawTotal * 0.20).round();
    }
    if (appliedCouponCode == 'MONSOON20') {
      return (rawTotal * 0.20).round();
    }
    if (appliedCouponCode == 'WELCOME10') {
      return (rawTotal * 0.10).round();
    }
    return 0;
  }

  int get totalAmount => (rawTotal - discountAmount).clamp(0, 9999999);

  void addService(ServiceModel service) {
    final idx = _items.indexWhere((it) => it.id == service.id || it.name == service.name);
    if (idx != -1) {
      _items[idx].quantity++;
    } else {
      _items.add(
        CartItem(
          id: service.id,
          name: service.name,
          studio: 'Creation Car Care Studio',
          price: service.price.round(),
          quantity: 1,
        ),
      );
    }
    notifyListeners();
  }

  void increment(String id) {
    final idx = _items.indexWhere((it) => it.id == id);
    if (idx != -1) {
      _items[idx].quantity++;
      notifyListeners();
    }
  }

  void decrement(String id) {
    final idx = _items.indexWhere((it) => it.id == id);
    if (idx != -1) {
      if (_items[idx].quantity > 1) {
        _items[idx].quantity--;
      } else {
        _items.removeAt(idx);
      }
      notifyListeners();
    }
  }

  void removeItem(String id) {
    _items.removeWhere((it) => it.id == id);
    notifyListeners();
  }

  void applyCoupon(String code, {double? discountPercentage}) {
    appliedCouponCode = code;
    _customDiscountPercentage = discountPercentage;
    notifyListeners();
  }

  void removeCoupon() {
    appliedCouponCode = null;
    _customDiscountPercentage = null;
    notifyListeners();
  }

  void clear() {
    _items.clear();
    appliedCouponCode = null;
    _customDiscountPercentage = null;
    notifyListeners();
  }
}
