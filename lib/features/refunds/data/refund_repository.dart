import '../domain/refund_model.dart';

class RefundRepository {
  static List<Refund> getSampleRefunds() {
    return [
      Refund(
        id: 'REF001',
        orderId: 'ORD12345',
        customerName: 'John Doe',
        customerEmail: 'john@example.com',
        productName: 'Wireless Headphones',
        amount: 99.99,
        status: RefundStatus.pending,
        reason: RefundReason.defective,
        reasonText: 'Left speaker not working',
        requestDate: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Refund(
        id: 'REF002',
        orderId: 'ORD12346',
        customerName: 'Jane Smith',
        customerEmail: 'jane@example.com',
        productName: 'Smartphone Case',
        amount: 24.99,
        status: RefundStatus.approved,
        reason: RefundReason.wrongItem,
        reasonText: 'Received wrong color',
        requestDate: DateTime.now().subtract(const Duration(days: 5)),
        processedDate: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Refund(
        id: 'REF003',
        orderId: 'ORD12347',
        customerName: 'Mike Johnson',
        customerEmail: 'mike@example.com',
        productName: 'Laptop Stand',
        amount: 49.99,
        status: RefundStatus.processed,
        reason: RefundReason.notAsDescribed,
        reasonText: 'Material quality not as expected',
        requestDate: DateTime.now().subtract(const Duration(days: 7)),
        processedDate: DateTime.now().subtract(const Duration(days: 3)),
        adminNotes: 'Refund processed via original payment method',
      ),
      Refund(
        id: 'REF004',
        orderId: 'ORD12348',
        customerName: 'Sarah Wilson',
        customerEmail: 'sarah@example.com',
        productName: 'Gaming Mouse',
        amount: 79.99,
        status: RefundStatus.rejected,
        reason: RefundReason.customerRequest,
        reasonText: 'Changed mind about purchase',
        requestDate: DateTime.now().subtract(const Duration(days: 10)),
        processedDate: DateTime.now().subtract(const Duration(days: 8)),
        adminNotes: 'Outside return window',
      ),
    ];
  }
}