import 'package:flutter/material.dart';
import 'widgets/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ecommerce Dashboard',
      theme: ThemeData(
        fontFamily: 'Serif',
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.amber),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
