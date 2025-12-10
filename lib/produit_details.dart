import 'dart:io';
import 'package:flutter/material.dart';
import 'model/produit.dart';

class ProduitDetails extends StatelessWidget {
  final Produit produit;
  const ProduitDetails({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(produit.libelle)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            produit.photo.isNotEmpty
                ? Image.file(File(produit.photo), height: 200, fit: BoxFit.cover)
                : Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: const Center(child: Icon(Icons.image, size: 60)),
                  ),
            const SizedBox(height: 20),
            Text(produit.libelle, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Prix : ${produit.prix.toStringAsFixed(2)} €', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 12),
            Text(produit.description, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
