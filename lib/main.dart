import 'package:flutter/material.dart';
import 'package:mood_quotes/quotes_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const QuotesScreen(),
    );
  }
}
