import 'package:flutter/foundation.dart';

import 'service_model.dart';

class WishlistStore extends ChangeNotifier {
  WishlistStore._();

  static final WishlistStore instance = WishlistStore._();

  final Map<String, ServiceModel> _services = {};

  List<ServiceModel> get services => List.unmodifiable(_services.values);

  bool contains(String serviceId) => _services.containsKey(serviceId);

  void add(ServiceModel service) {
    _services[service.id] = service;
    notifyListeners();
  }

  void toggle(ServiceModel service) {
    if (_services.containsKey(service.id)) {
      _services.remove(service.id);
    } else {
      _services[service.id] = service;
    }
    notifyListeners();
  }

  void remove(String serviceId) {
    if (_services.remove(serviceId) != null) {
      notifyListeners();
    }
  }
}
