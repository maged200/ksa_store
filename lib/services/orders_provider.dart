import 'package:flutter/material.dart';

class OrdersProvider extends ChangeNotifier {
  // Example order list (replace with your model)
  final List<Map<String, dynamic>> _orders = [
    {
      'orderId': 'ORD-12346',
      'date': 'Apr 20, 2025',
      'items': '2 items',
      'price': '\$84.50',
      'status': 'Shipped',
      'statusColor': Colors.purple,
      'fromCountry': 'Germany',
      'fromColor': Colors.lightBlueAccent,
      'toCountry': 'Canada',
      'toColor': Colors.deepOrange,
      'tracking': 'TRK-8765432109',
    },
    // Add more orders as needed
  ];

  List<Map<String, dynamic>> get orders => _orders;
}
