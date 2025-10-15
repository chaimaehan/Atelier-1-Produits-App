import 'package:flutter/material.dart';
import 'produits_list.dart';
import 'details_page.dart';
import 'about_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Produits App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const ProduitsList(),
        '/details': (context) => const DetailsPage(),
        '/about': (context) => const AboutPage(),
      },
    );
  }
}
