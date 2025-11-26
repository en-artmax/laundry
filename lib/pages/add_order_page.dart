// lib/pages/add_order_page.dart
import 'package:flutter/material.dart';
import '../models/order.dart';
import '../data/order_data.dart';

class AddOrderPage extends StatefulWidget {
  const AddOrderPage({super.key});

  @override
  State<AddOrderPage> createState() => _AddOrderPageState();
}

class _AddOrderPageState extends State<AddOrderPage> {
  final _formKey = GlobalKey<FormState>();

  final _customerController = TextEditingController();
  final _weightController = TextEditingController();
  final _piecesController = TextEditingController();

  String _serviceType = 'Wash and Dry';
  DateTime? _pickupDateTime;
  DateTime? _deliveryDateTime;
  String _paymentMethod = 'Cash';
  bool _isPaid = false;

  Future<DateTime?> _selectDateTime(BuildContext context, DateTime? initial) async {
    final date = await showDatePicker(
      context: context,
      initialDate: initial ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (date == null) return null;

    final time = await showTimePicker(
      context: context,
      initialTime: initial != null ? TimeOfDay.fromDateTime(initial) : TimeOfDay.now(),
    );
    if (time == null) return null;

    return DateTime(date.year, date.month, date.day, time.hour, time.minute);
  }

  double _parseDouble(String text) => double.tryParse(text) ?? 0;
  int _parseInt(String text) => int.tryParse(text) ?? 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Laundry Order")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Customer Name
              TextFormField(
                controller: _customerController,
                decoration: const InputDecoration(labelText: "Customer Name"),
                validator: (val) => val == null || val.isEmpty ? "Enter customer name" : null,
              ),
              const SizedBox(height: 12),

              // Service Type
              DropdownButtonFormField<String>(
                value: _serviceType,
                items: const [
                  DropdownMenuItem(value: 'Wash and Dry', child: Text("Wash and Dry")),
                  DropdownMenuItem(value: 'Wash, Dry and Fold', child: Text("Wash, Dry and Fold")),
                  DropdownMenuItem(value: 'Dry', child: Text("Dry")),
                ],
                onChanged: (val) => setState(() => _serviceType = val!),
                decoration: const InputDecoration(labelText: "Select Service"),
              ),
              const SizedBox(height: 12),

              // Quantity
              TextFormField(
                controller: _weightController,
                decoration: const InputDecoration(labelText: "Weight (kg)"),
                keyboardType: TextInputType.number,
              ),
              TextFormField(
                controller: _piecesController,
                decoration: const InputDecoration(labelText: "Pieces (optional)"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),

              // Pickup & Delivery
              ListTile(
                title: const Text('Select Pickup Time'),
                subtitle: Text(_pickupDateTime != null ? _pickupDateTime.toString() : 'Not set'),
                trailing: IconButton(
                  icon: const Icon(Icons.calendar_month),
                  onPressed: () async {
                    final picked = await _selectDateTime(context, _pickupDateTime);
                    if (picked != null) setState(() => _pickupDateTime = picked);
                  },
                ),
              ),
              ListTile(
                title: const Text('Select Delivery Time'),
                subtitle: Text(_deliveryDateTime != null ? _deliveryDateTime.toString() : 'Not set'),
                trailing: IconButton(
                  icon: const Icon(Icons.calendar_month),
                  onPressed: () async {
                    final picked = await _selectDateTime(context, _deliveryDateTime);
                    if (picked != null) setState(() => _deliveryDateTime = picked);
                  },
                ),
              ),
              const SizedBox(height: 12),

              // Payment
              DropdownButtonFormField<String>(
                value: _paymentMethod,
                items: const [
                  DropdownMenuItem(value: 'Cash', child: Text("Cash")),
                  DropdownMenuItem(value: 'E-wallet', child: Text("E-wallet")),
                  DropdownMenuItem(value: 'Online', child: Text("Online")),
                ],
                onChanged: (val) => setState(() => _paymentMethod = val!),
                decoration: const InputDecoration(labelText: "Payment Method"),
              ),
              SwitchListTile(
                title: const Text("Paid"),
                value: _isPaid,
                onChanged: (val) => setState(() => _isPaid = val),
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;

                  final order = Order(
                    customerName: _customerController.text,
                    serviceType: _serviceType,
                    weightKg: _parseDouble(_weightController.text),
                    pieceCount: _parseInt(_piecesController.text),
                    pickupDateTime: _pickupDateTime,
                    deliveryDateTime: _deliveryDateTime,
                    paymentMethod: _paymentMethod,
                    isPaid: _isPaid,
                    status: 'Ongoing',
                  );

                  orders.add(order);
                  Navigator.pop(context);
                },
                child: const Text("Add Order"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
