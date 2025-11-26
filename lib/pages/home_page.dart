import 'package:flutter/material.dart';

import '../data/order_data.dart';
import 'add_order_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int get ongoingCount => orders.where((o) => o.status == 'Ongoing').length;
  int get readyCount => orders.where((o) => o.status == 'Ready').length;
  int get paidCount => orders.where((o) => o.isPaid).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kupal's Laundry shop"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Summary cards row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _summaryCard("Ongoing", ongoingCount, Colors.orange),
                  _summaryCard("Ready", readyCount, Colors.green),
                  _summaryCard("Paid", paidCount, Colors.blue),
                ],
              ),
              const SizedBox(height: 50),

              // Centered square card
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddOrderPage()),
                    ).then((_) => setState(() {}));
                  },
                  child: Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: Colors.lightBlueAccent,
                    child: Container(
                      width: 180,
                      height: 180,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.add_circle_outline, size: 50, color: Colors.white),
                          SizedBox(height: 16),
                          Text(
                            "Add Laundry Order",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _summaryCard(String title, int count, Color color) {
    return Card(
      color: color,
      child: SizedBox(
        width: 100,
        height: 100,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "$count",
                style: const TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              Text(
                title,
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
