class Produit {
  String id;
  String libelle;
  String description;
  double prix;
  String photo;

  Produit({
    required this.id,
    required this.libelle,
    required this.description,
    required this.prix,
    required this.photo,
  });
  Produit.empty()
  :id='',
  libelle='',
  description='',
  prix=0,
  photo='';
  }
