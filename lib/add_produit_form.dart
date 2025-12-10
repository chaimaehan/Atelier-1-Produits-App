import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'model/produit.dart';

class AddProduitForm extends StatefulWidget {
  final Function(Produit) onAddProduit;

  const AddProduitForm({super.key, required this.onAddProduit});

  @override
  State<AddProduitForm> createState() => _AddProduitFormState();
}

class _AddProduitFormState extends State<AddProduitForm> {
  final _formKey = GlobalKey<FormState>();
  final Produit _produit = Produit(libelle: '', description: '', prix: 0, photo: '');
  String? _pickedImagePath;

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => _pickedImagePath = pickedFile.path);
    }
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      _produit.photo = _pickedImagePath ?? '';
      widget.onAddProduit(_produit);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un produit')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Libellé'),
                  onSaved: (v) => _produit.libelle = v ?? '',
                  validator: (v) => (v == null || v.isEmpty) ? 'Libellé requis' : null,
                ),
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Description'),
                  onSaved: (v) => _produit.description = v ?? '',
                ),
               TextFormField(
  decoration: const InputDecoration(labelText: 'Prix'),
  keyboardType: TextInputType.number,
  validator: (v) {
    if (v == null || v.isEmpty) return 'Prix requis';
    final value = double.tryParse(v);
    if (value == null || value <= 0) return 'Entrez un prix valide (> 0)';
    return null;
  },
  onSaved: (v) {
    _produit.prix = double.parse(v!);
  },
),

                const SizedBox(height: 10),
                GestureDetector(
                  onTap: _pickImage,
                  child: _pickedImagePath == null
                      ? Container(
                          height: 150,
                          color: Colors.grey[200],
                          child: const Icon(Icons.add_a_photo, size: 40),
                        )
                      : Image.file(File(_pickedImagePath!), height: 150, fit: BoxFit.cover),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _saveForm,
                  child: const Text('Enregistrer'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
