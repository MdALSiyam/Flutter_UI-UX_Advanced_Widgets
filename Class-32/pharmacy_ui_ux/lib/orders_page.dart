import 'package:flutter/material.dart';

class OrderRecord {
  final String orderId;
  final String customerName;
  final String summary;
  final String total;
  final String status;

  const OrderRecord({
    required this.orderId,
    required this.customerName,
    required this.summary,
    required this.total,
    required this.status,
  });
}

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  static const List<OrderRecord> orders = [
    OrderRecord(
      orderId: '#ORD-1024',
      customerName: 'Tanvir Ahmed',
      summary: 'Napa Extra (2 strips), Sergel 20mg (1 strip)',
      total: '৳120',
      status: 'Delivered',
    ),
    OrderRecord(
      orderId: '#ORD-1025',
      customerName: 'Nusrat Jahan',
      summary: 'Napa Syrup (1 bottle), Tusca Plus (1 bottle)',
      total: '৳130',
      status: 'Pending',
    ),
    OrderRecord(
      orderId: '#ORD-1026',
      customerName: 'Rafiqul Islam',
      summary: 'Azithrocin 500mg (1 strip), Savlon 100ml',
      total: '৳275',
      status: 'Processing',
    ),
  ];

  Color _statusColor(String status) {
    switch (status) {
      case 'Delivered':
        return Colors.green;
      case 'Processing':
        return Colors.blue;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        final badgeColor = _statusColor(order.status);
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: badgeColor.withValues(alpha: 0.15),
              child: Icon(Icons.receipt_long, color: badgeColor),
            ),
            title: Text(
              '${order.orderId} • ${order.customerName}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${order.summary}\nTotal: ${order.total}'),
            isThreeLine: true,
            trailing: Chip(
              label: Text(
                order.status,
                style: TextStyle(
                  color: badgeColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              backgroundColor: badgeColor.withValues(alpha: 0.12),
              side: BorderSide.none,
            ),
          ),
        );
      },
    );
  }
}
