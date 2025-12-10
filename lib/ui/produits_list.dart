import 'package:flutter/material.dart';
import '../dao/produit_dao.dart';
import '../data/base.dart';
import 'add_produit_form.dart';
import 'produit_box.dart';

class ProduitsList extends StatelessWidget {
  final ProduitDAO produitDAO;

  const ProduitsList({super.key, required this.produitDAO});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste des Produits')),
      body: StreamBuilder<List<Produit>>(
        stream: produitDAO.watchAllProduits(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final produits = snapshot.data!;
          return ListView.builder(
            itemCount: produits.length,
            itemBuilder: (context, index) {
              final p = produits[index];
              return ProduitBox(
                produit: p,
                onDelete: () => produitDAO.deleteProduit(p.id),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddProduitForm(produitDAO: produitDAO),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
