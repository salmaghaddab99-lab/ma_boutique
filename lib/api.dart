import 'dart:convert';

import 'package:http/http.dart' as http;

// Télécharge les produits et renvoie la liste « products » de la réponse.
Future<List<dynamic>> chargerProduits() async {
  final url = Uri.parse('https://dummyjson.com/products?limit=20');
  final reponse = await http.get(url);

  // 200 = succès. Sinon, l'exception est reçue par le FutureBuilder.
  if (reponse.statusCode != 200) {
    throw Exception('Erreur du serveur : ${reponse.statusCode}');
  }

  final donnees = jsonDecode(reponse.body);
  return donnees['products'];
}
