import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_page.dart';
import 'login_page.dart';

void main() async {
  // Obligatoire avant d'utiliser un plugin (shared_preferences) dans main().
  WidgetsFlutterBinding.ensureInitialized();

  // On lit la mémoire pour choisir la première page.
  final prefs = await SharedPreferences.getInstance();
  final connecte = prefs.getBool('connecte') ?? false;
  final nom = prefs.getString('nom') ?? '';

  runApp(MyApp(connecte: connecte, nom: nom));
}

class MyApp extends StatelessWidget {
  final bool connecte;
  final String nom;

  const MyApp({super.key, required this.connecte, required this.nom});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ma Boutique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreen),
        scaffoldBackgroundColor: const Color(0xFFF9FAF0),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.lightGreen,
          foregroundColor: Colors.black87,
        ),
      ),
      // Dans Chrome, permet de tirer la liste avec la souris.
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: PointerDeviceKind.values.toSet(),
      ),
      home: connecte ? HomePage(nom: nom) : const LoginPage(),
    );
  }
}
