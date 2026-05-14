enum RefundStatus { pending, approved, rejected, processed }

enum RefundReason { defective, wrongItem, notAsDescribed, customerRequest, other }

class Refund {
  final String id;
  final String orderId;
  final String customerName;
  final String customerEmail;
  final String productName;
  final double amount;
  final RefundStatus status;
  final RefundReason reason;
  final String reasonText;
  final DateTime requestDate;
  final DateTime? processedDate;
  final String? adminNotes;

  const Refund({
    required this.id,
    required this.orderId,
    required this.customerName,
    required this.customerEmail,
    required this.productName,
    required this.amount,
    required this.status,
    required this.reason,
    required this.reasonText,
    required this.requestDate,
    this.processedDate,
    this.adminNotes,
  });
}