import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'apropos_page.dart';
import 'login_page.dart';
import 'produits_page.dart';

class MyDrawer extends StatelessWidget {
  final String nom;

  const MyDrawer({super.key, required this.nom});

  // Ferme le tiroir, puis ouvre la page demandée.
  void ouvrir(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  Future<void> seDeconnecter(BuildContext context) async {
    // On garde le navigator : le tiroir n'existera plus après sa fermeture.
    final navigator = Navigator.of(context);
    navigator.pop();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('connecte');
    await prefs.remove('nom');

    navigator.pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const SizedBox(height: 24),
          Image.asset('assets/logo.png', height: 90),
          const SizedBox(height: 12),
          Text(
            nom,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.home, color: Colors.lightGreen),
            title: const Text('Accueil'),
            // Le tiroir est sur l'accueil : le fermer suffit pour y revenir.
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.store, color: Colors.lightGreen),
            title: const Text('Produits'),
            onTap: () => ouvrir(context, const ProduitsPage()),
          ),
          ListTile(
            leading: const Icon(Icons.info, color: Colors.lightGreen),
            title: const Text('À propos'),
            onTap: () => ouvrir(context, const AproposPage()),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Déconnexion'),
            onTap: () => seDeconnecter(context),
          ),
        ],
      ),
    );
  }
}
