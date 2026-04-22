import 'package:billetnayo/vue/auth.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:billetnayo/vue/accueil.dart'; // Assure-toi que le chemin est correct

class ChargementPage extends StatefulWidget {
  const ChargementPage({super.key});
  @override
  _ChargementPageState createState() => _ChargementPageState();
}

class _ChargementPageState extends State<ChargementPage> {
  @override
  void initState() {
    super.initState();
    routage();
  }

  routage() async {
    Future.delayed(const Duration(seconds: 3), () {
      // Vérifie que le widget est toujours présent
      if (mounted) {
        Navigator.pushReplacement(
          context,
          //MaterialPageRoute(builder: (context) => Acceuil()),
          MaterialPageRoute(builder: (context) => AuthPage()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent, // Fond de l'écran
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Texte avec le nom de l'application
                Text(
                  'Billet NaYo',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: String.fromEnvironment("name"),
                  ),
                ),
                SizedBox(height: 20), // Espacement
                // Animation de chargement
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 20, // Positionnement en bas de l'écran
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "By EUREKA",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
