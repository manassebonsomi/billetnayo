import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'dart:math';
import 'package:billetnayo/classe/fullcourse.dart';

class PaiementPage extends StatefulWidget {
  final FullCourse course;
  const PaiementPage({super.key, required this.course});

  @override
  _PaiementPageState createState() => _PaiementPageState(course: course);
}

class _PaiementPageState extends State<PaiementPage> {
  final FullCourse course;
  _PaiementPageState({required this.course});
  String _selectedPayment = "M-Pesa";
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  void _validateAndProceed() {
    String name = _nameController.text.trim();
    String phoneNumber = _phoneController.text.trim();
    phoneNumber = _normalizePhoneNumber(phoneNumber);

    if (name.isEmpty) {
      _showError("Veuillez entrer votre nom.");
      return;
    }
    if (name.length > 20) {
      _showError("Le nom ne doit pas dépasser 20 caractères.");
      return;
    }
    if (phoneNumber.isEmpty) {
      _showError("Veuillez entrer un numéro de téléphone.");
      return;
    }

    bool isValidPhoneNumber(String phone) {
      return phone.length == 10 &&
          phone.split('').every((char) => '0123456789'.contains(char));
    }

    if (!isValidPhoneNumber(phoneNumber)) {
      _showError(
        "Le numéro de téléphone doit contenir exactement 10 chiffres.",
      );
      return;
    }

    bool isValidPrefix(String phone) {
      List<String> validPrefixes = [
        "081",
        "082",
        "083",
        "084",
        "085",
        "089",
        "080",
        "097",
        "099",
      ];
      return validPrefixes.any((prefix) => phone.startsWith(prefix));
    }

    if (!isValidPrefix(phoneNumber)) {
      _showError(
        "Le numéro de téléphone doit commencer par 081, 082, 083, 084, 085, 089, 097, 099 ou 080.",
      );
      return;
    }

    String referenceNumber = _generateReferenceNumber();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => InformationPage(
              selectedPayment: _selectedPayment,
              phoneNumber: phoneNumber,
              name: name,
              //var: course.prix,
              referenceNumber: referenceNumber,
            ),
      ),
    );
  }

  String _normalizePhoneNumber(String phone) {
    if (phone.startsWith('+243')) {
      phone = '0' + phone.substring(4);
    } else if (phone.startsWith('00243')) {
      phone = '0' + phone.substring(5);
    } else if (phone.startsWith('243')) {
      phone = '0' + phone.substring(3);
    }
    return phone;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  String _generateReferenceNumber() {
    String randomLetters = String.fromCharCodes(
      List.generate(3, (_) => Random().nextInt(26) + 65),
    );
    return "$randomLetters${DateTime.now().millisecondsSinceEpoch}${Random().nextInt(100)}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paiement"),
        backgroundColor: const Color.fromARGB(255, 72, 170, 235),
      ),
      body: SingleChildScrollView(
        // Ajout du scroll
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Opérateur de paiement",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildPaymentOption(
                "Orange Money",
                "assets/orange-money-logo.jpg",
                "Orange Money",
              ),
              _buildPaymentOption("M-Pesa", "assets/m-pesa-logo.jpg", "M-Pesa"),
              _buildPaymentOption(
                "Airtel Money",
                "assets/airtel-money-logo.png",
                "Airtel Money",
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _nameController,
                keyboardType: TextInputType.text,
                maxLength: 20,
                decoration: const InputDecoration(
                  labelText: "Nom",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: "Numéro de téléphone",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: _validateAndProceed,
                  child: const Text("Valider"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String title, String imagePath, String value) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPayment = value;
        });
      },
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          child: Row(
            children: [
              Image.asset(imagePath, width: 40, height: 40),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Text(
                      "Règlement par paiement mobile",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Icon(
                _selectedPayment == value
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color: _selectedPayment == value ? Colors.orange : Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InformationPage extends StatelessWidget {
  final String selectedPayment;
  final String phoneNumber;
  final String name;
  final String referenceNumber;

  const InformationPage({
    super.key,
    required this.selectedPayment,
    required this.phoneNumber,
    required this.name,
    required this.referenceNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Informations Client"),
        backgroundColor: const Color.fromARGB(255, 72, 170, 235),
      ),
      body: SingleChildScrollView(
        // Ajout du scroll
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Container(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Nom du client :",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Opérateur de paiement sélectionnée :",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        selectedPayment,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color.fromARGB(255, 243, 33, 33),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Numéro de téléphone :",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(phoneNumber, style: const TextStyle(fontSize: 18)),
                      const SizedBox(height: 20),
                      const Text(
                        "Numéro de référence :",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        referenceNumber,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "CODE QR :",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      QrImageView(
                        data: referenceNumber,
                        size: 200,
                        backgroundColor: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
