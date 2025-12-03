import 'package:flutter/material.dart';
import 'package:mobil_hub/pages/daihatsu_home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 255, 255, 255)),
      ),
      home: const DaihatsuHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
