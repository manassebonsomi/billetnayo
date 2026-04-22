// To parse this JSON data, do
//
//     final fullCourse = fullCourseFromJson(jsonString);

import 'dart:convert';

List<FullCourse> fullCourseFromJson(String str) =>
    List<FullCourse>.from(json.decode(str).map((x) => FullCourse.fromJson(x)));

String fullCourseToJson(List<FullCourse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class FullCourse {
  int trajet;
  int course;
  String villeProvenance;
  String villeDestination;
  String prix;
  String dateDepart;
  String heureDepart;
  String etatCourse;
  int capaciteMaximale;
  int nombreReservation;
  int numeroBus;

  FullCourse({
    required this.trajet,
    required this.course,
    required this.villeProvenance,
    required this.villeDestination,
    required this.prix,
    required this.dateDepart,
    required this.heureDepart,
    required this.etatCourse,
    required this.capaciteMaximale,
    required this.nombreReservation,
    required this.numeroBus,
  });

  factory FullCourse.fromJson(Map<String, dynamic> json) => FullCourse(
    trajet: json["trajet"],
    course: json["course"],
    villeProvenance: json["villeProvenance"],
    villeDestination: json["villeDestination"],
    prix: json["prix"],
    dateDepart: json["dateDepart"],
    heureDepart: json["heureDepart"],
    etatCourse: json["etatCourse"],
    capaciteMaximale: json["capaciteMaximale"],
    nombreReservation: json["nombreReservation"],
    numeroBus: json["numeroBus"],
  );

  Map<String, dynamic> toJson() => {
    "trajet": trajet,
    "course": course,
    "villeProvenance": villeProvenance,
    "villeDestination": villeDestination,
    "prix": prix,
    "dateDepart": dateDepart,
    "heureDepart": heureDepart,
    "etatCourse": etatCourse,
    "capaciteMaximale": capaciteMaximale,
    "nombreReservation": nombreReservation,
    "numeroBus": numeroBus,
  };
}
