class OrderItem {
  final String name;
  final int quantity;

  const OrderItem({required this.name, required this.quantity});

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
    name: json['name'] as String,
    quantity: json['quantity'] as int,
  );

  Map<String, dynamic> toJson() => {'name': name, 'quantity': quantity};
}

class Order {
  final String id;
  final DateTime date;
  final double total;
  final List<OrderItem> items;
  final String delivery;
  final String payment;
  const Order({
    required this.id,
    required this.date,
    required this.total,
    required this.items,
    this.delivery = '',
    this.payment = '',
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'] as String? ?? json['date'] as String,
    date: DateTime.parse(json['date'] as String),
    total: (json['total'] as num).toDouble(),
    items: [
      for (final item in json['items'] as List)
        OrderItem.fromJson(item as Map<String, dynamic>),
    ],
    delivery: json['delivery'] as String? ?? '',
    payment: json['payment'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date.toIso8601String(),
    'total': total,
    'items': [for (final item in items) item.toJson()],
    'delivery': delivery,
    'payment': payment,
  };
}
