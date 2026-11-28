class OfferModel {
  final String id;
  final String title;
  final String couponCode;
  final double discountPercentage;
  final String description;
  final String validUntil;
  final bool isActive;
  final String applicableService;

  const OfferModel({
    required this.id,
    required this.title,
    required this.couponCode,
    required this.discountPercentage,
    required this.description,
    required this.validUntil,
    required this.isActive,
    required this.applicableService,
  });
  factory OfferModel.fromMap(Map<String, dynamic> map) {
    return OfferModel(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      couponCode: map['couponCode'] as String? ?? '',
      discountPercentage: (map['discountPercentage'] as num?)?.toDouble() ?? 0,
      description: map['description'] as String? ?? '',
      validUntil: map['validUntil'] as String? ?? '',
      isActive: map['isActive'] as bool? ?? false,
      applicableService: map['applicableService'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'couponCode': couponCode,
        'discountPercentage': discountPercentage,
        'validUntil': validUntil,
        'isActive': isActive,
        'applicableService': applicableService,
      };
}
