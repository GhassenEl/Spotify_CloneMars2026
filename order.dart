class Order {
  final String id;
  final String clientId;
  final List<OrderItem> items;
  final double subtotal;
  final double shippingCost;
  final double tax;
  final double total;
  final String status; // 'pending', 'confirmed', 'processing', 'shipped', 'delivered', 'cancelled'
  final String paymentMethod;
  final String paymentStatus; // 'pending', 'paid', 'failed', 'refunded'
  final String shippingAddress;
  final String? trackingNumber;
  final String? carrier;
  final DateTime orderDate;
  final DateTime? deliveredDate;
  final String? notes;

  Order({
    required this.id,
    required this.clientId,
    required this.items,
    required this.subtotal,
    required this.shippingCost,
    required this.tax,
    required this.total,
    required this.status,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.shippingAddress,
    this.trackingNumber,
    this.carrier,
    required this.orderDate,
    this.deliveredDate,
    this.notes,
  });
}

class OrderItem {
  final String productId;
  final String productName;
  final double price;
  final int quantity;
  final double? discount;

  OrderItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    this.discount,
  });

  double get total => (price - (discount ?? 0)) * quantity;
}