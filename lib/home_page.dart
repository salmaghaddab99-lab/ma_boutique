import 'package:flutter/material.dart';

import 'my_drawer.dart';
import 'produits_page.dart';

class HomePage extends StatelessWidget {
  final String nom;

  const HomePage({super.key, required this.nom});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ma Boutique')),
      drawer: MyDrawer(nom: nom),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Image.asset('assets/logo.png', width: 130),
              const SizedBox(height: 20),
              Text(
                'Bonjour, $nom !',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Découvrez nos produits',
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightGreen,
                  foregroundColor: Colors.black87,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProduitsPage(),
                    ),
                  );
                },
                child: const Text('Voir les produits'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
