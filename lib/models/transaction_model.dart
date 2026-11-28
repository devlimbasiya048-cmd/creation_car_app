class TransactionModel {
  final String transactionId;
  final String customerName;
  final String bookingId;
  final String paymentMethod;
  final double amount;
  final String date;
  final String status; // 'SUCCESS', 'PENDING', 'FAILED', 'REFUNDED'

  const TransactionModel({
    required this.transactionId,
    required this.customerName,
    required this.bookingId,
    required this.paymentMethod,
    required this.amount,
    required this.date,
    required this.status,
  });
  
  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      transactionId: map['transactionId'] as String? ?? '',
      customerName: map['customerName'] as String? ?? '',
      bookingId: map['bookingId'] as String? ?? '',
      paymentMethod: map['paymentMethod'] as String? ?? '',
      amount: (map['amount'] as num?)?.toDouble() ?? 0.0,
      date: map['date'] as String? ?? '',
      status: map['status'] as String? ?? 'PENDING',
    );
  }

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      transactionId: json['transactionId'] as String? ?? '',
      customerName: json['customerName'] as String? ?? '',
      bookingId: json['bookingId'] as String? ?? '',
      paymentMethod: json['paymentMethod'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      date: json['date'] as String? ?? '',
      status: json['status'] as String? ?? 'PENDING',
    );
  }

  Map<String, dynamic> toMap() => {
        'transactionId': transactionId,
        'customerName': customerName,
        'bookingId': bookingId,
        'paymentMethod': paymentMethod,
        'amount': amount,
        'date': date,
        'status': status,
        
      };
}
