import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart' as ui;

import 'firebase_options.dart';
import 'login_ecran.dart';
import 'data/base.dart';
import 'dao/produit_dao.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  ui.FirebaseUIAuth.configureProviders([
    ui.EmailAuthProvider(),
  ]);

  final database = ProduitsDatabase();
  final produitDAO = ProduitDAO(database);

  runApp(MyApp(produitDAO: produitDAO));
}

class MyApp extends StatelessWidget {
  final ProduitDAO produitDAO;

  const MyApp({super.key, required this.produitDAO});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginEcran(produitDAO: produitDAO),
    );
  }
}