class ClientInfo {
  final String name;
  final String address;
  final String email;
  final String? phone;

  ClientInfo({
    required this.name,
    required this.address,
    required this.email,
    this.phone,
  });
}

class InvoiceItem {
  final String description;
  final int quantity;
  final double unitPrice;
  final double total;

  InvoiceItem({
    required this.description,
    required this.quantity,
    required this.unitPrice,
    required this.total,
  });
}

class Invoice {
  final String id;
  final String orderId;
  final String invoiceNumber;
  final DateTime issueDate;
  final DateTime dueDate;
  final ClientInfo clientInfo;
  final List<InvoiceItem> items;
  final double subtotal;
  final double taxRate;
  final double taxAmount;
  final double total;
  final String status; // 'pending', 'paid', 'overdue', 'cancelled'
  final DateTime? paidDate;
  final String? paymentReference;

  Invoice({
    required this.id,
    required this.orderId,
    required this.invoiceNumber,
    required this.issueDate,
    required this.dueDate,
    required this.clientInfo,
    required this.items,
    required this.subtotal,
    required this.taxRate,
    required this.taxAmount,
    required this.total,
    required this.status,
    this.paidDate,
    this.paymentReference,
  });
}