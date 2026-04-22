import 'dart:convert';

List<Course> CourseFromJson(String str) =>
    List<Course>.from(json.decode(str).map((x) => Course.fromJson(x)));

String CourseToJson(List<Course> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Course {
  int idCourse;
  int idTrajet;
  int idBus;
  int idChauffeur;
  int idReceveur;
  DateTime jourDepart;
  String heureDepart;
  String etat;

  Course({
    required this.idCourse,
    required this.idTrajet,
    required this.idBus,
    required this.idChauffeur,
    required this.idReceveur,
    required this.jourDepart,
    required this.heureDepart,
    required this.etat,
  });

  factory Course.fromJson(Map<String, dynamic> json) => Course(
    idCourse: json["id_course"],
    idTrajet: json["id_trajet"],
    idBus: json["id_bus"],
    idChauffeur: json["id_chauffeur"],
    idReceveur: json["id_receveur"],
    jourDepart: DateTime.parse(json["jour_depart"]),
    heureDepart: json["heure_depart"],
    etat: json["etat"],
  );

  Map<String, dynamic> toJson() => {
    "id_course": idCourse,
    "id_trajet": idTrajet,
    "id_bus": idBus,
    "id_chauffeur": idChauffeur,
    "id_receveur": idReceveur,
    "jour_depart": jourDepart.toIso8601String(),
    "heure_depart": heureDepart,
    "etat": etat,
  };
}
