// lib/routes.dart
import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/add_order_page.dart';
import 'pages/orders_page.dart';
import 'pages/order_details_page.dart';
import 'pages/history_page.dart';
import 'models/order.dart';

class AppRoutes {
  static const home = '/';
  static const addOrder = '/add-order';
  static const orders = '/orders';
  static const orderDetails = '/order-details'; // routed with arguments
  static const history = '/history';

  /// Static routes for pages that don't require arguments.
  static Map<String, WidgetBuilder> routes = {
    home: (context) => const HomePage(),
    addOrder: (context) => const AddOrderPage(),
    orders: (context) => const OrdersPage(),
    history: (context) => const HistoryPage(),
  };

  /// Use this to handle routes that require arguments (like OrderDetailsPage).
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == orderDetails) {
      final args = settings.arguments;
      if (args is Order) {
        return MaterialPageRoute(
          builder: (context) => OrderDetailsPage(order: args),
          settings: settings,
        );
      } else {
        // If no proper args supplied, show simple error page
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Route error')),
            body: const Center(child: Text('Invalid arguments for order details')),
          ),
        );
      }
    }

    // fallback to null so Flutter can use routes map or show unknown route
    return null;
  }
}
