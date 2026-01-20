import 'package:flutter/material.dart';
import 'package:rmcomfortzoneapp/screens/about_screen.dart';
import 'package:rmcomfortzoneapp/screens/home_screen.dart';
import 'package:rmcomfortzoneapp/screens/product_screen.dart';
import 'package:rmcomfortzoneapp/screens/settings_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // static const List<String> names = [
  //   "Jake",
  //   "Emily",
  //   "Michael",
  //   "William",
  //   "Bert",
  //   "Maddy",
  //   "Ron",
  //   "Diego",
  //   "Kolby",
  // ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RMPlaysMC Studios App',
      theme: ThemeData(fontFamily: 'Inter'),
      home: HomeScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
        '/products': (context) => const ProductScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/about': (context) => const AboutScreen()
      },
    );
  }
}
