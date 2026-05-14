import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: 'Search orders...',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    DropdownButton<String>(
                      value: 'All',
                      items: const [
                        DropdownMenuItem(value: 'All', child: Text('All Status')),
                        DropdownMenuItem(value: 'Pending', child: Text('Pending')),
                        DropdownMenuItem(value: 'Processing', child: Text('Processing')),
                        DropdownMenuItem(value: 'Shipped', child: Text('Shipped')),
                        DropdownMenuItem(value: 'Delivered', child: Text('Delivered')),
                      ],
                      onChanged: (value) {},
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Card(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surfaceContainerHighest,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                      ),
                      child: const Row(
                        children: [
                          Expanded(child: Text('Order ID', style: TextStyle(fontWeight: FontWeight.bold))),
                          Expanded(child: Text('Customer', style: TextStyle(fontWeight: FontWeight.bold))),
                          Expanded(child: Text('Total', style: TextStyle(fontWeight: FontWeight.bold))),
                          Expanded(child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold))),
                          Expanded(child: Text('Date', style: TextStyle(fontWeight: FontWeight.bold))),
                          Expanded(child: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold))),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                        itemCount: 15,
                        itemBuilder: (context, index) => ListTile(
                          title: Row(
                            children: [
                              Expanded(child: Text('#ORD${1000 + index}')),
                              Expanded(child: Text('Customer ${index + 1}')),
                              Expanded(child: Text('\$${(index + 1) * 25}.99')),
                              Expanded(
                                child: Chip(
                                  label: Text(_getStatus(index)),
                                  backgroundColor: _getStatusColor(index),
                                ),
                              ),
                              Expanded(child: Text('2024-01-${15 + index}')),
                              Expanded(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.visibility),
                                      onPressed: () {},
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.edit),
                                      onPressed: () {},
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getStatus(int index) {
    final statuses = ['Pending', 'Processing', 'Shipped', 'Delivered'];
    return statuses[index % statuses.length];
  }

  Color _getStatusColor(int index) {
    final colors = [Colors.orange, Colors.blue, Colors.purple, Colors.green];
    return colors[index % colors.length];
  }
}