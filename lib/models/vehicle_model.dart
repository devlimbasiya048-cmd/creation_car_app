class VehicleModel {
  final String id;
  final String type; // 'Car' or 'Bike'
  final String brand;
  final String model;
  final String registrationNumber;
  final String isPrimary; // 'Yes' or 'No'
  final String? color; // Optional field for vehicle color

  const VehicleModel({
    required this.id,
    required this.type,
    required this.brand,
    required this.model,
    required this.registrationNumber,
    required this.isPrimary,
    this.color,
  });

  factory VehicleModel.fromMap(Map<String, dynamic> map) {
    return VehicleModel(
      id: map['id'] as String? ?? '',
      type: map['type'] as String? ?? '',
      brand: map['brand'] as String? ?? '',
      model: map['model'] as String? ?? '',
      registrationNumber: map['registrationNumber'] as String? ?? '',
      isPrimary: map['isPrimary'] as String? ?? 'No',
      color: map['color'] as String?, // Optional field for vehicle color
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'type': type,
        'brand': brand,
        'model': model,
        'registrationNumber': registrationNumber,
        'isPrimary': isPrimary,
        'color': color,
      };
}
