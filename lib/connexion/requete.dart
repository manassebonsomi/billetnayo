import 'package:http/http.dart' as http;
import 'package:billetnayo/classe/ville.dart';
import 'package:billetnayo/classe/course.dart';
import 'package:billetnayo/classe/fullcourse.dart';

class Services {
  //final String _url = "192.168.43.123";
  //final int _port = 5000;
  static Future<List<Ville>> getVilles() async {
    try {
      final resultat = await http.get(
        Uri.parse('http://192.168.1.69:5000/villes'),
      );
      if (resultat.statusCode == 200) {
        final List<Ville> listeVille = villeFromJson(resultat.body);

        return listeVille;
      } else {
        return [];
      }
    } catch (e) {
      //print("Erreur SQL: $e");
      return [];
    }
  }

  static Future<List<Course>> getCourses(
    int idProvenance,
    idDestination,
  ) async {
    try {
      final resultat = await http.get(
        Uri.parse(
          'http://192.168.1.69:5000/courses/$idProvenance/$idDestination',
        ),
      );
      if (resultat.statusCode == 200) {
        final List<Course> listeCourse = CourseFromJson(resultat.body);

        return listeCourse;
      } else {
        return [];
      }
    } catch (e) {
      //print("Erreur SQL: $e");
      return [];
    }
  }

  static Future<List<FullCourse>> getFullCourses(
    int idProvenance,
    idDestination,
  ) async {
    try {
      final resultat = await http.get(
        Uri.parse(
          'http://192.168.1.69:5000/fullcourses/$idProvenance/$idDestination',
        ),
      );
      if (resultat.statusCode == 200) {
        final List<FullCourse> listeCourse = fullCourseFromJson(resultat.body);

        return listeCourse;
      } else {
        return [];
      }
    } catch (e) {
      //print("Erreur SQL: $e");
      return [];
    }
  }
}
