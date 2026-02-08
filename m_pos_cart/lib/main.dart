import 'package:flutter/material.dart';
import 'package:m_pos_cart/features/auth/presentation/pages/screens/pos_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'POS',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),
      home: const PosScreen(),
    );
  }
}
