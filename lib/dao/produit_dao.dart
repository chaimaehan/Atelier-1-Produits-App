import 'package:drift/drift.dart';
import '../data/base.dart';

part 'produit_dao.g.dart';

@DriftAccessor(tables: [Produits])
class ProduitDAO extends DatabaseAccessor<ProduitsDatabase>
    with _$ProduitDAOMixin {
  ProduitDAO(ProduitsDatabase db) : super(db);

  Stream<List<Produit>> watchAllProduits() => select(produits).watch();
  Future<int> insertProduit(ProduitsCompanion produit) =>
      into(produits).insert(produit);
  Future deleteProduit(int id) =>
      (delete(produits)..where((tbl) => tbl.id.equals(id))).go();
}
