import 'package:flutter/material.dart';

class ProduitPage extends StatefulWidget {
  final String titre;
  final num prix; // num : le prix peut être un entier ou un décimal
  final String image;
  final int stock;

  const ProduitPage({
    super.key,
    required this.titre,
    required this.prix,
    required this.image,
    required this.stock,
  });

  @override
  State<ProduitPage> createState() => _ProduitPageState();
}

class _ProduitPageState extends State<ProduitPage> {
  int quantite = 1;

  void diminuer() {
    if (quantite > 1) {
      setState(() {
        quantite--;
      });
    }
  }

  void augmenter() {
    if (quantite < widget.stock) {
      setState(() {
        quantite++;
      });
    }
  }

  void ajouterAuPanier() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$quantite × ${widget.titre} ajouté(s) au panier'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Recalculé à chaque setState.
    final total = quantite * widget.prix;

    return Scaffold(
      appBar: AppBar(title: const Text('Produit')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Image.network(
                widget.image,
                height: 220,
                webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.image, size: 120),
              ),
              const SizedBox(height: 16),
              Text(
                widget.titre,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${widget.prix} USD',
                style: const TextStyle(fontSize: 18, color: Colors.green),
              ),
              Text(
                'Stock : ${widget.stock}',
                style: const TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.black87,
                    ),
                    onPressed: diminuer,
                    icon: const Icon(Icons.remove),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      '$quantite',
                      style: const TextStyle(fontSize: 26),
                    ),
                  ),
                  IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.lightGreen,
                      foregroundColor: Colors.black87,
                    ),
                    onPressed: augmenter,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'Total : ${total.toStringAsFixed(2)} USD',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: ajouterAuPanier,
                child: const Text('Ajouter au panier'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
