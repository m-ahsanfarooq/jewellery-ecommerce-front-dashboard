import 'package:chi_ui_kit/chi_ui_kit.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'widgets/home_page.dart';

void main() {
  if (kDebugMode) {
    ApiClient.create('http://192.168.1.103:3014/api/v1/');
  } else {
    ApiClient.create('https://abc.com/api/v1/');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LotusbyHina',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor:Color.fromRGBO(239, 200, 179, 1), 
          elevation: 2,
        ),
        fontFamily: 'Serif',
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.amber),
        scaffoldBackgroundColor: Color.fromRGBO(239, 200, 179, 1),//Colors.white,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
