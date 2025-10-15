import 'package:flutter/material.dart';
import 'produit_box.dart';
import 'add_produit.dart';

class ProduitsList extends StatefulWidget {
  const ProduitsList({super.key});

  @override
  State<ProduitsList> createState() => _ProduitsListState();
}

class _ProduitsListState extends State<ProduitsList> {
  List<Map<String, dynamic>> produits = [
    {"nom": "Produit A", "selected": false},
    {"nom": "Produit B", "selected": false},
    {"nom": "Produit C", "selected": false},
  ];

  void onChangedCheckbox(int index, bool? value) {
    setState(() {
      produits[index]["selected"] = value ?? false;
    });
  }

  void delProduit(int index) {
    setState(() {
      produits.removeAt(index);
    });
  }

  void addProduit(String nomProduit) {
    setState(() {
      produits.add({"nom": nomProduit, "selected": false});
    });
  }

  void deleteSelected() {
    setState(() {
      produits.removeWhere((p) => p["selected"]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des Produits"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: deleteSelected,
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menu Principal',
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('HOME'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('À propos'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/about');
              },
            ),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: produits.length,
        itemBuilder: (context, index) {
          final produit = produits[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                '/details',
                arguments: produit["nom"],
              );
            },
            child: ProduitBox(
              nomProduit: produit["nom"],
              selProduit: produit["selected"],
              onChanged: (val) => onChangedCheckbox(index, val),
              delProduit: () => delProduit(index),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final nouveau = await showDialog<String>(
            context: context,
            builder: (context) => const AddProduit(),
          );
          if (nouveau != null && nouveau.isNotEmpty) {
            addProduit(nouveau);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
