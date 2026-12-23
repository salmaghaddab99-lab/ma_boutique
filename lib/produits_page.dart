import 'package:flutter/material.dart';

import 'api.dart';
import 'produit_page.dart';

class ProduitsPage extends StatefulWidget {
  const ProduitsPage({super.key});

  @override
  State<ProduitsPage> createState() => _ProduitsPageState();
}

class _ProduitsPageState extends State<ProduitsPage> {
  late Future<List<dynamic>> produits;

  @override
  void initState() {
    super.initState();
    // Lancé une seule fois, et non à chaque build.
    produits = chargerProduits();
  }

  // Bonus : relance le téléchargement.
  Future<void> recharger() async {
    final nouveaux = chargerProduits();
    setState(() {
      produits = nouveaux;
    });
    try {
      await nouveaux;
    } catch (_) {
      // Le FutureBuilder affiche déjà l'erreur.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
      body: FutureBuilder<List<dynamic>>(
        future: produits,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Impossible de charger les produits'),
                  TextButton(
                    onPressed: recharger,
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }

          final liste = snapshot.data!;
          return RefreshIndicator(
            onRefresh: recharger,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: liste.length,
              itemBuilder: (context, index) {
                final produit = liste[index];
                return ListTile(
                  leading: Image.network(
                    produit['thumbnail'],
                    width: 56,
                    webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                    errorBuilder: (context, error, stackTrace) =>
                        const SizedBox(width: 56, child: Icon(Icons.image)),
                  ),
                  title: Text(produit['title']),
                  subtitle: Text('${produit['price']} USD'),
                  // Bonus : la note du produit.
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 18),
                      Text('${produit['rating']}'),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProduitPage(
                          titre: produit['title'],
                          prix: produit['price'],
                          image: produit['thumbnail'],
                          stock: produit['stock'],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
