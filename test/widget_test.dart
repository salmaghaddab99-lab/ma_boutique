import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ma_boutique/main.dart';
import 'package:ma_boutique/produit_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Un champ vide affiche un message', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MyApp(connecte: false, nom: ''));
    await tester.tap(find.text('Se connecter'));
    await tester.pump();
    expect(find.text('Remplissez tous les champs'), findsOneWidget);
  });

  testWidgets('Connexion mémorisée, puis déconnexion', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(const MyApp(connecte: false, nom: ''));

    await tester.enterText(find.byType(TextField).first, 'Salma');
    await tester.enterText(find.byType(TextField).last, 'test');
    await tester.tap(find.text('Se connecter'));
    await tester.pumpAndSettle();
    expect(find.text('Bonjour, Salma !'), findsOneWidget);
    expect(prefs.getBool('connecte'), true);
    expect(prefs.getString('nom'), 'Salma');

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Déconnexion'));
    await tester.pumpAndSettle();
    expect(find.text('Connectez-vous pour continuer'), findsOneWidget);
    expect(prefs.getBool('connecte'), null);
    expect(prefs.getString('nom'), null);
  });

  testWidgets('Quantité entre 1 et le stock, et total', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ProduitPage(
          titre: 'Red Lipstick',
          prix: 12.99,
          image: 'https://example.com/image.png',
          stock: 3,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(find.text('Total : 12.99 USD'), findsOneWidget);

    for (var i = 0; i < 4; i++) {
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
    }
    expect(find.text('Total : 38.97 USD'), findsOneWidget);

    await tester.ensureVisible(find.text('Ajouter au panier'));
    await tester.tap(find.text('Ajouter au panier'));
    await tester.pump();
    expect(find.text('3 × Red Lipstick ajouté(s) au panier'), findsOneWidget);
  });
}
