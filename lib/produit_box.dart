import 'dart:io';
import 'package:flutter/material.dart';
import 'model/produit.dart';

class ProduitBox extends StatelessWidget {
  final Produit produit;

  const ProduitBox({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    final hasPhoto = produit.photo.isNotEmpty;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: hasPhoto
            ? Image.file(File(produit.photo), width: 60, height: 60, fit: BoxFit.cover)
            : const Icon(Icons.image, size: 40),
        title: Text(produit.libelle),
        subtitle: Text('${produit.prix.toStringAsFixed(2)} €'),
      ),
    );
  }
}
