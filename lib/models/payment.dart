import 'payment_method.dart';

class Payment {
  final String id;
  final double amount;
  final DateTime date;
  final PaymentMethod method;

  Payment({
    required this.id,
    required this.amount,
    required this.date,
    required this.method,
  });

  Payment copyWith({
    String? id,
    double? amount,
    DateTime? date,
    PaymentMethod? method,
  }) {
    return Payment(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      method: method ?? this.method,
    );
  }
}


