import 'package:flutter/material.dart';

void main() {
  runApp(AgecalcualtorApp());
}

class AgecalcualtorApp extends StatelessWidget {
  const AgecalcualtorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Age Calculatator App",
      home: Scaffold(),
    );
  }
}
