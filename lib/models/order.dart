import 'cart_item.dart';

class Order {
  final String id;
  final DateTime dateTime;
  final String tableNumber;
  final List<CartItem> items;
  final double subtotal;
  final double tax;
  final double total;
  final String status;
  final String? customerName;
  final String? paymentMethod;

  Order({
    required this.id,
    required this.dateTime,
    required this.tableNumber,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.total,
    this.status = 'Completed',
    this.customerName,
    this.paymentMethod,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'dateTime': dateTime.toIso8601String(),
      'tableNumber': tableNumber,
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'tax': tax,
      'total': total,
      'status': status,
      'customerName': customerName,
      'paymentMethod': paymentMethod,
    };
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      dateTime: DateTime.parse(json['dateTime'] as String),
      tableNumber: json['tableNumber'] as String,
      items: (json['items'] as List)
          .map((item) => CartItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      subtotal: (json['subtotal'] as num).toDouble(),
      tax: (json['tax'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      status: json['status'] as String? ?? 'Completed',
      customerName: json['customerName'] as String?,
      paymentMethod: json['paymentMethod'] as String?,
    );
  }
}
