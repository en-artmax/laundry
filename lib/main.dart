import 'package:flutter/material.dart';
import 'navigation_root.dart'; // make sure the path is correct

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LaundryLog',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: NavigationRoot(), // remove const
    );
  }
}
