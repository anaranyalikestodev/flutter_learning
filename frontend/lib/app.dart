import 'package:flutter/material.dart';
import 'screens/graph_screen.dart';

class TransportApp extends StatelessWidget {
  const TransportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const GraphScreen(),
    );
  }
}
