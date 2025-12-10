import 'package:flutter/material.dart';
import '../data/base.dart';

class ProduitBox extends StatelessWidget {
  final Produit produit;
  final VoidCallback onDelete;

  const ProduitBox({super.key, required this.produit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(produit.nom),
        subtitle: Text('${produit.prix} MAD'),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
