import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/main_navigator.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  runApp(const SiakadApp());
}

class SiakadApp extends StatelessWidget {
  const SiakadApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIAKAD Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F6F8),
        primaryColor: const Color(0xFF2C44D4),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const MainNavigator(),
    );
  }
}