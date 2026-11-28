class NotificationModel {
  final String id;
  final String title;
  final String message;
  final String timestamp;
  final bool isRead;
  final String type; // 'booking', 'offer', 'system'

  const NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.isRead,
    required this.type,
  });

  factory NotificationModel.fromMap(Map<String, dynamic> map) {
    return NotificationModel(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      message: map['message'] as String? ?? '',
      timestamp: map['timestamp'] as String? ?? '',
      isRead: map['isRead'] as bool? ?? false,
      type: map['type'] as String? ?? 'system',
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'message': message,
        'timestamp': timestamp,
        'isRead': isRead,
        'type': type,
        
      };
}
