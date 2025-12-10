import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:firebase_ui_auth/firebase_ui_auth.dart' as ui;
import 'package:flutter/material.dart';
import 'produits_list.dart';
import '../dao/produit_dao.dart';

class LoginEcran extends StatelessWidget {
  final ProduitDAO produitDAO;

  const LoginEcran({super.key, required this.produitDAO});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {

        // 🔹 NON connecté → Formulaire FirebaseUI
        if (!snapshot.hasData) {
          return ui.SignInScreen(
            providers: [ui.EmailAuthProvider()],
          );
        }
        // 🔹 CONNECTÉ → Afficher email + bouton déconnexion + Produits
       
        final user = snapshot.data!;

        return Scaffold(
          appBar: AppBar(
            title: const Text("Accueil"),
            actions: [
              IconButton(
                onPressed: () {
                  FirebaseAuth.instance.signOut();
                },
                icon: const Icon(Icons.logout),
              )
            ],
          ),

          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ⭐ AFFICHE L’EMAIL DE L’UTILISATEUR CONNECTÉ
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  "Connecté : ${user.email}",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              // ⭐ LA LISTE DES PRODUITS
              Expanded(
                child: ProduitsList(produitDAO: produitDAO),
              )
            ],
          ),
        );
      },
    );
  }
}