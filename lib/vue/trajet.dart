import 'package:flutter/material.dart';
import 'package:billetnayo/vue/paiement.dart';
import 'package:billetnayo/connexion/requete.dart';
import 'package:billetnayo/classe/fullcourse.dart';

class TrajetPage extends StatefulWidget {
  final int idDepart;
  final int idDestination;

  TrajetPage({super.key, required this.idDepart, required this.idDestination});

  @override
  _TrajetPageState createState() => _TrajetPageState();
}

class _TrajetPageState extends State<TrajetPage> {
  late Future<List<FullCourse>> _coursesFuture;

  @override
  void initState() {
    super.initState();
    _coursesFuture = fetchCourses();
  }

  Future<List<FullCourse>> fetchCourses() async {
    try {
      return await Services.getFullCourses(
        widget.idDepart,
        widget.idDestination,
      );
    } catch (e) {
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFE8E8E8),
      appBar: AppBar(
        title: const Text("Trajets disponibles"),
        backgroundColor: const Color(0xFFDC9814),
        elevation: 0,
      ),
      body: FutureBuilder<List<FullCourse>>(
        future: _coursesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.blueAccent),
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Aucune course trouvée !'));
          } else {
            List<FullCourse> courses = snapshot.data!;
            return ListView.builder(
              padding: EdgeInsets.symmetric(
                horizontal: width < 350 ? 8 : 16,
                vertical: 12,
              ),
              itemCount: courses.length,
              itemBuilder: (context, index) {
                final course = courses[index];
                return CourseCard(course: course);
              },
            );
          }
        },
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final FullCourse course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final int nombrePlaceDisponible =
        course.capaciteMaximale - course.nombreReservation;

    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: EdgeInsets.all(width < 350 ? 12 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.directions_bus,
                  color: Colors.blueAccent,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "${course.villeProvenance} → ${course.villeDestination}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: width < 350 ? 14 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            infoRow(
              Icons.access_time,
              "Départ: ${course.dateDepart} à ${course.heureDepart}",
              width,
            ),
            const SizedBox(height: 4),
            infoRow(
              Icons.event_seat,
              nombrePlaceDisponible > 0
                  ? "$nombrePlaceDisponible places disponibles"
                  : "Complet",
              width,
              color: nombrePlaceDisponible > 0 ? Colors.black : Colors.red,
            ),
            const SizedBox(height: 4),
            infoRow(
              Icons.monetization_on,
              "${course.prix} CDF",
              width,
              color: Colors.green,
            ),
            const SizedBox(height: 10),

            /// Correct conditionnal rendering:
            nombrePlaceDisponible != 0
                ? Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFDC9814),
                      padding: EdgeInsets.symmetric(
                        horizontal: width < 350 ? 12 : 16,
                        vertical: width < 350 ? 8 : 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.arrow_forward_ios, size: 14),
                    label: const Text(
                      "Voir Détails",
                      style: TextStyle(fontSize: 14),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => DetailTrajetPage(trajet: course),
                        ),
                      );
                    },
                  ),
                )
                : const SizedBox.shrink(), // Empty widget if not "complet"
          ],
        ),
      ),
    );
  }

  Widget infoRow(
    IconData icon,
    String text,
    double width, {
    Color color = Colors.black,
  }) {
    return Row(
      children: [
        Icon(icon, size: width < 350 ? 16 : 20, color: color),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            text,
            style: TextStyle(color: color, fontSize: width < 350 ? 12 : 14),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class DetailTrajetPage extends StatefulWidget {
  final FullCourse trajet;

  DetailTrajetPage({Key? key, required this.trajet}) : super(key: key);

  @override
  _DetailTrajetPageState createState() => _DetailTrajetPageState();
}

class _DetailTrajetPageState extends State<DetailTrajetPage> {
  String? lieuDepart;
  final List<String> lieuxDisponibles = [
    "Limete 7e rue",
    "Cité Verte",
    "Marché de la Liberté",
  ];

  int quantiteBillets = 1;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final int placesDisponibles =
        widget.trajet.capaciteMaximale - widget.trajet.nombreReservation;

    double prixTotal = quantiteBillets * double.parse(widget.trajet.prix);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("Détails du trajet"),
        backgroundColor: Colors.blueAccent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(width < 350 ? 12 : 20),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 5,
          child: Padding(
            padding: EdgeInsets.all(width < 350 ? 14 : 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${widget.trajet.villeProvenance} → ${widget.trajet.villeDestination}",
                  style: TextStyle(
                    fontSize: width < 350 ? 16 : 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                infoRow(
                  Icons.access_time,
                  "Départ: ${widget.trajet.heureDepart}",
                  width,
                ),
                const SizedBox(height: 4),
                infoRow(
                  Icons.event_seat,
                  "Places disponibles: $placesDisponibles",
                  width,
                ),
                const SizedBox(height: 4),
                infoRow(
                  Icons.monetization_on,
                  "Prix unitaire: ${widget.trajet.prix} FC",
                  width,
                  color: Colors.green,
                ),
                const SizedBox(height: 4),
                infoRow(
                  Icons.bus_alert_rounded,
                  "Le bus : B${widget.trajet.numeroBus}",
                  width,
                  color: Colors.green,
                ),
                const Divider(height: 20),

                // Lieu départ
                Text(
                  "📍 Choisissez votre lieu de départ :",
                  style: TextStyle(
                    fontSize: width < 350 ? 14 : 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButton<String>(
                  value: lieuDepart,
                  hint: const Text("Sélectionner un lieu"),
                  isExpanded: true,
                  items:
                      lieuxDisponibles
                          .map(
                            (lieu) => DropdownMenuItem(
                              value: lieu,
                              child: Text(lieu),
                            ),
                          )
                          .toList(),
                  onChanged: (value) {
                    setState(() {
                      lieuDepart = value;
                    });
                  },
                ),
                const SizedBox(height: 20),

                // Quantité de billets
                Text(
                  "🎫 Nombre de billets :",
                  style: TextStyle(
                    fontSize: width < 350 ? 14 : 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed:
                          quantiteBillets > 1
                              ? () {
                                setState(() {
                                  quantiteBillets--;
                                });
                              }
                              : null,
                      icon: Icon(
                        Icons.remove_circle,
                        color:
                            quantiteBillets > 1
                                ? Colors.blueAccent
                                : Colors.grey,
                        size: 28,
                      ),
                    ),
                    Text("$quantiteBillets", style: TextStyle(fontSize: 18)),
                    IconButton(
                      onPressed:
                          quantiteBillets < placesDisponibles
                              ? () {
                                setState(() {
                                  quantiteBillets++;
                                });
                              }
                              : null,
                      icon: Icon(
                        Icons.add_circle,
                        color:
                            quantiteBillets < placesDisponibles
                                ? Colors.blueAccent
                                : Colors.grey,
                        size: 28,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Prix total
                Center(
                  child: Text(
                    "Prix total : $prixTotal FC",
                    style: TextStyle(
                      fontSize: width < 350 ? 16 : 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Bouton valider
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: EdgeInsets.symmetric(
                        horizontal: width < 350 ? 20 : 30,
                        vertical: width < 350 ? 10 : 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (lieuDepart != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "$quantiteBillets billet(s) confirmé(s) depuis $lieuDepart",
                            ),
                          ),
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => PaiementPage(
                                  course: widget.trajet, // Infos à passer
                                ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Veuillez choisir un lieu de départ"),
                          ),
                        );
                      }
                    },
                    child: Text(
                      "Valider",
                      style: TextStyle(fontSize: width < 350 ? 14 : 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget infoRow(
    IconData icon,
    String text,
    double width, {
    Color color = Colors.grey,
  }) {
    return Row(
      children: [
        Icon(icon, size: width < 350 ? 16 : 20, color: color),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            text,
            style: TextStyle(fontSize: width < 350 ? 12 : 14),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
