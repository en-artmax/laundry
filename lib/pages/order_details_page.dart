// lib/pages/order_details_page.dart
import 'package:flutter/material.dart';
import '../models/order.dart';

class OrderDetailsPage extends StatefulWidget {
  final Order order;
  const OrderDetailsPage({super.key, required this.order});

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  late bool _isPaid;
  late String _status;

  @override
  void initState() {
    super.initState();
    _isPaid = widget.order.isPaid;
    _status = widget.order.status;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Order Details")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text("Customer: ${widget.order.customerName}", style: const TextStyle(fontSize: 18)),
            Text("Service: ${widget.order.serviceType}", style: const TextStyle(fontSize: 18)),
            Text("Price: \₱${widget.order.totalPrice.toStringAsFixed(2)}", style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            SwitchListTile(
              title: const Text("Paid"),
              value: _isPaid,
              onChanged: (val) {
                setState(() {
                  _isPaid = val;
                  widget.order.isPaid = val;
                });
              },
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Text("Status: "),
                const SizedBox(width: 12),
                DropdownButton<String>(
                  value: _status,
                  items: const [
                    DropdownMenuItem(value: 'Ongoing', child: Text("Ongoing")),
                    DropdownMenuItem(value: 'Ready', child: Text("Ready")),
                    DropdownMenuItem(value: 'Completed', child: Text("Completed")),
                  ],
                  onChanged: (val) {
                    setState(() {
                      _status = val!;
                      widget.order.status = val;
                      // add a timestamp/status update entry
                      widget.order.statusUpdates.add("${DateTime.now().toIso8601String()}: status -> $val");
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (widget.order.pickupDateTime != null) Text("Pickup: ${widget.order.pickupDateTime}"),
            if (widget.order.deliveryDateTime != null) Text("Delivery: ${widget.order.deliveryDateTime}"),
            const SizedBox(height: 20),
            const Text("Live updates:", style: TextStyle(fontWeight: FontWeight.bold)),
            Expanded(
              child: ListView.builder(
                itemCount: widget.order.statusUpdates.length,
                itemBuilder: (context, index) => ListTile(
                  title: Text(widget.order.statusUpdates[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
