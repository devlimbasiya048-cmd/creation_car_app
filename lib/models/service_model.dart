class ServiceModel {
  final String id;
  final String name;
  final String category; // 'Car Washing & Spa', 'Ceramic Coating', 'Paint Protection (PPF)', etc.
  final double price;
  final int durationMinutes;
  final double rating;
  final int reviewsCount;
  final String description;
  final List<String> whatsIncluded;
  final bool isActive;
  final bool isWishlisted;
  final String warrantyPeriod;

 
  final String imagePath;

  /// Returns the exact proper image asset specifically matching this service
  String get resolvedImage {
    if (imagePath.isNotEmpty) return imagePath;
    final lowerId = id.toLowerCase();
    final lowerName = name.toLowerCase();

    // 1. Correction
    if (lowerId.contains('aroma') || lowerName.contains('aroma')) {
      return 'assets/services/aroma_therapy.jpg';
    }
    if (lowerId.contains('stain') || lowerName.contains('stain') || lowerName.contains('salt')) {
      return 'assets/services/stain_removal.jpg';
    }
    if (lowerId.contains('scratch') || lowerName.contains('scratch') || lowerName.contains('windshield scratch')) {
      return 'assets/services/windshield_scratch.jpg';
    }

    // 2. Protection (PPF)
    if (lowerId.contains('bumper') || lowerName.contains('bumper')) {
      return 'assets/services/bumper_ppf.jpg';
    }
    if (lowerId.contains('headlight') || lowerName.contains('headlight') || lowerName.contains('taillight')) {
      return 'assets/services/headlight_ppf.jpg';
    }
    if (lowerId.contains('ppf') || lowerName.contains('ppf') || lowerName.contains('protection')) {
      return 'assets/services/full_ppf.jpg';
    }

    // 3. Ceramic Coating
    if (lowerId.contains('glass') || lowerName.contains('glass') || (lowerName.contains('windshield') && lowerName.contains('ceramic'))) {
      return 'assets/services/glass_coating.jpg';
    }
    if (lowerId.contains('top-coat') || lowerName.contains('top coat') || lowerName.contains('shield')) {
      return 'assets/services/water_beading.jpg';
    }
    if (lowerId.contains('nano') || lowerName.contains('nano') || lowerName.contains('9h') || lowerName.contains('ceramic')) {
      return 'assets/services/nano_ceramic.jpg';
    }

    // 4. Washing & Spa
    if (lowerId.contains('foam') || lowerName.contains('foam') || lowerName.contains('express') || lowerName.contains('wash')) {
      return 'assets/services/foam_wash.jpg';
    }
    if (lowerId.contains('interior') || lowerName.contains('sanitization') || lowerName.contains('spa')) {
      return 'assets/services/interior_spa.jpg';
    }
    if (lowerId.contains('underbody') || lowerName.contains('rust') || lowerName.contains('chassis')) {
      return 'assets/services/underbody_wash.jpg';
    }

    return 'assets/services/foam_wash.jpg';
  }

  const ServiceModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.durationMinutes,
    required this.rating,
    required this.reviewsCount,
    required this.description,
    required this.whatsIncluded,
    required this.isActive,
    required this.isWishlisted,
    required this.warrantyPeriod,
    this.imagePath = '',
  });

  factory ServiceModel.fromMap(Map<String, dynamic> map) {
    return ServiceModel(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      category: map['category'] as String? ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      durationMinutes: map['durationMinutes'] as int? ?? 0,
      rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
      reviewsCount: map['reviewsCount'] as int? ?? 0,
      description: map['description'] as String? ?? '',
      whatsIncluded: List<String>.from(map['whatsIncluded'] as List<dynamic>? ?? []),
      isActive: map['isActive'] as bool? ?? true,
      isWishlisted: map['isWishlisted'] as bool? ?? false,
      warrantyPeriod: map['warrantyPeriod'] as String? ?? '',
      imagePath: map['imagePath'] as String? ?? '',
    );
  }
  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'category': category,
        'price': price,
        'durationMinutes': durationMinutes,
        'rating': rating,
        'reviewsCount': reviewsCount,
        'description': description,
        'whatsIncluded': whatsIncluded,
        'isActive': isActive,
        'isWishlisted': isWishlisted,
        'warrantyPeriod': warrantyPeriod,
        'imagePath': imagePath,
      };
}
