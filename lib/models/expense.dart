import 'category.dart';
import 'payment.dart';

class Expense {
  final String id;
  final String description;
  final double amount;
  final DateTime date;
  final Category category;
  final Payment payment;

  Expense({
    required this.id,
    required this.description,
    required this.amount,
    required this.date,
    required this.category,
    required this.payment,
  });

  Expense copyWith({
    String? id,
    String? description,
    double? amount,
    DateTime? date,
    Category? category,
    Payment? payment,
  }) {
    return Expense(
      id: id ?? this.id,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      category: category ?? this.category,
      payment: payment ?? this.payment,
    );
  }
}


