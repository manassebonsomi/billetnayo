import 'dart:convert';

List<Ville> villeFromJson(String str) =>
    List<Ville>.from(json.decode(str).map((x) => Ville.fromJson(x)));

String villeToJson(List<Ville> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Ville {
  int idVille;
  String nom;
  String province;

  Ville({required this.idVille, required this.nom, required this.province});

  factory Ville.fromJson(Map<String, dynamic> json) => Ville(
    idVille: json["idVille"],
    nom: json["nom"],
    province: json["province"],
  );

  Map<String, dynamic> toJson() => {
    "idVille": idVille,
    "nom": nom,
    "province": province,
  };
}
