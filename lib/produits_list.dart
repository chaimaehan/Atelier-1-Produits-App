import 'package:flutter/material.dart';
import 'model/produit.dart';
import 'produit_box.dart';
import 'add_produit_form.dart';
import 'produit_details.dart';

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  final List<Produit> produits = [];

  void saveProduit(Produit p) {
    setState(() => produits.add(p));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste des Produits')),
      body: produits.isEmpty
          ? const Center(child: Text('Aucun produit ajouté.'))
          : ListView.builder(
              itemCount: produits.length,
              itemBuilder: (context, index) {
                final p = produits[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ProduitDetails(produit: p)),
                  ),
                  child: ProduitBox(produit: p),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddProduitForm(onAddProduit: saveProduit)),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
