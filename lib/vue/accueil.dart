import 'package:flutter/material.dart';
import 'package:billetnayo/classe/ville.dart';
import 'package:billetnayo/connexion/requete.dart';
import 'package:billetnayo/vue/trajet.dart';

class Acceuil extends StatefulWidget {
  const Acceuil({super.key});

  @override
  _AcceuilState createState() => _AcceuilState();
}

class _AcceuilState extends State<Acceuil> {
  String provenance = "";
  var provenanceId = -1;

  String destination = "";
  var destinationId = -1;
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          _selectedIndex == 0
              ? buildProcedureScreen()
              : buildReservationsScreen(),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_car),
            label: 'Procédure',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt),
            label: 'Mes Réservations',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget buildProcedureScreen() {
    return Scaffold(
      body: SingleChildScrollView(
        // Ajout du scroll
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 50),
              const Text(
                "Bienvenue",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const Text(
                "Billet NaYo",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const Text(
                "Profitez de la meilleure expérience de réservation de Bus",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 20),
              Center(child: Image.asset('assets/taxi.jpg', height: 200)),
              const SizedBox(height: 20),
              Center(
                child: rechercheInteractive("Où êtes-vous ?", "provenance"),
              ),
              const SizedBox(height: 20),
              Center(
                child: rechercheInteractive("Où allez-vous ?", "destination"),
              ),
              const SizedBox(height: 50),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Validation des champs (trajets)
                    if (provenance.isEmpty || destination.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Veuillez correctement remplir les champs",
                          ),
                        ),
                      );
                    } else if (provenance == destination) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "La destination ne peut être la même que la provenance",
                          ),
                        ),
                      );
                    } else if (provenance != destination) {
                      // Navigation vers la page de trajet
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => TrajetPage(
                                idDepart: provenanceId,
                                idDestination: destinationId,
                              ),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                  child: const Text('Valider'),
                ),
              ),
              const SizedBox(
                height: 30,
              ), // Pour éviter que le bouton soit collé au bord bas
            ],
          ),
        ),
      ),
    );
  }

  Widget buildReservationsScreen() {
    return const Center(
      child: Text(
        "Mes Réservations",
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }

  Future<List<Ville>> listVille() async {
    try {
      final List<Ville> items = await Services.getVilles();
      return items;
    } catch (e) {
      return [];
    }
  }

  rechercheInteractive(var titre, var type) {
    return FutureBuilder<List<Ville>>(
      future: listVille(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Erreur : ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("Aucune ville trouvée"));
        } else {
          List<Ville> items = snapshot.data!;

          return SearchAnchor(
            builder: (BuildContext context, SearchController controller) {
              return SearchBar(
                controller: controller,
                hintText: titre,
                onChanged: (value) {
                  controller.openView(); // Ouvre la vue de recherche
                },
                leading: const Icon(Icons.place),
              );
            },
            suggestionsBuilder: (
              BuildContext context,
              SearchController controller,
            ) {
              final query = controller.text.toLowerCase();
              final results =
                  items
                      .where((item) => item.nom.toLowerCase().contains(query))
                      .toList();

              return results.map((suggestion) {
                return ListTile(
                  title: Text(suggestion.nom),
                  onTap: () {
                    if (type == "provenance") {
                      provenance = suggestion.nom;
                      provenanceId = suggestion.idVille;
                    } else if (type == "destination") {
                      destination = suggestion.nom;
                      destinationId = suggestion.idVille;
                    }

                    controller.closeView(suggestion.nom);
                  },
                );
              });
            },
          );
        }
      },
    );
  }
}








// import 'package:flutter/material.dart';
// import 'package:billetnayo/classe/ville.dart';
// import 'package:billetnayo/connexion/requete.dart';
// import 'package:billetnayo/vue/trajet.dart';

// class Acceuil extends StatefulWidget {
//   const Acceuil({super.key});

//   @override
//   _AcceuilState createState() => _AcceuilState();
// }

// class _AcceuilState extends State<Acceuil> {
//   String provenance = "";
//   var provenanceId = -1;

//   String destination = "";
//   var destinationId = -1;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         // Ajout du scroll
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const SizedBox(height: 50),
//               const Text(
//                 "Bienvenue",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               const Text(
//                 "Billet NaYO",
//                 style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 5),
//               const Text(
//                 "Profitez de la meilleure expérience de réservation de taxi",
//                 style: TextStyle(fontSize: 14, color: Colors.grey),
//               ),
//               const SizedBox(height: 20),
//               Center(child: Image.asset('assets/taxi.jpg', height: 200)),
//               const SizedBox(height: 20),
//               Center(
//                 child: rechercheInteractive("Où êtes-vous ?", "provenance"),
//               ),
//               const SizedBox(height: 20),
//               Center(
//                 child: rechercheInteractive("Où allez-vous ?", "destination"),
//               ),
//               const SizedBox(height: 50),
//               Center(
//                 child: ElevatedButton(
//                   onPressed: () {
//                     // Validation des champs (trajets)
//                     if (provenance.isEmpty || destination.isEmpty) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text(
//                             "Veuillez correctement remplir les champs",
//                           ),
//                         ),
//                       );
//                     } else if (provenance == destination) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text(
//                             "La destination ne peut être la même que la provenance",
//                           ),
//                         ),
//                       );
//                     } else if (provenance != destination) {
//                       // Navigation vers la page de trajet
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder:
//                               (context) => TrajetPage(
//                                 idDepart: provenanceId,
//                                 idDestination: destinationId,
//                               ),
//                         ),
//                       );
//                     }
//                   },
//                   style: ElevatedButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 40,
//                       vertical: 15,
//                     ),
//                     textStyle: const TextStyle(fontSize: 16),
//                   ),
//                   child: const Text('Valider'),
//                 ),
//               ),
//               const SizedBox(
//                 height: 30,
//               ), // Pour éviter que le bouton soit collé au bord bas
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Future<List<Ville>> listVille() async {
//     try {
//       final List<Ville> items = await Services.getVilles();
//       return items;
//     } catch (e) {
//       return [];
//     }
//   }

//   rechercheInteractive(var titre, var type) {
//     return FutureBuilder<List<Ville>>(
//       future: listVille(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Center(child: CircularProgressIndicator());
//         } else if (snapshot.hasError) {
//           return Center(child: Text("Erreur : ${snapshot.error}"));
//         } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//           return const Center(child: Text("Aucune ville trouvée"));
//         } else {
//           List<Ville> items = snapshot.data!;

//           return SearchAnchor(
//             builder: (BuildContext context, SearchController controller) {
//               return SearchBar(
//                 controller: controller,
//                 hintText: titre,
//                 onChanged: (value) {
//                   controller.openView(); // Ouvre la vue de recherche
//                 },
//                 leading: const Icon(Icons.place),
//               );
//             },
//             suggestionsBuilder: (
//               BuildContext context,
//               SearchController controller,
//             ) {
//               final query = controller.text.toLowerCase();
//               final results =
//                   items
//                       .where((item) => item.nom.toLowerCase().contains(query))
//                       .toList();

//               return results.map((suggestion) {
//                 return ListTile(
//                   title: Text(suggestion.nom),
//                   onTap: () {
//                     if (type == "provenance") {
//                       provenance = suggestion.nom;
//                       provenanceId = suggestion.idVille;
//                     } else if (type == "destination") {
//                       destination = suggestion.nom;
//                       destinationId = suggestion.idVille;
//                     }

//                     controller.closeView(suggestion.nom);
//                   },
//                 );
//               });
//             },
//           );
//         }
//       },
//     );
//   }
// }

