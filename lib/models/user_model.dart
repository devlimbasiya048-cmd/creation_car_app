class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? profileImage;
  final bool isBlocked;
  final int totalBookings;
  final double totalSpent;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.profileImage,
    this.isBlocked = false,
    this.totalBookings = 0, 
    this.totalSpent = 0.0,

  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
      profileImage: map['profileImage'] as String?,
      isBlocked: map['isBlocked'] as bool? ?? false,
      totalBookings: map['totalBookings'] as int? ?? 0,
      totalSpent: (map['totalSpent'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
        'profileImage': profileImage,
        'isBlocked': isBlocked,
        'totalBookings': totalBookings,
        'totalSpent': totalSpent,
      
      };
}
