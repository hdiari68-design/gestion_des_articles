import 'package:flutter/material.dart';

class InfosPage extends StatelessWidget {
  const InfosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informations sur l\'application'),   // ligne 10
        backgroundColor: const Color(0xFF4FC3D0),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Gestion des articles',
              style: TextStyle(fontSize: 30, color: Colors.green),
            ),
            Text(
              'Version 1.0',
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,                     // ligne 25 : italique
                color: Colors.blueGrey,
              ),
            ),
            Text(
              'Auteur : Mamadou Hassimiou Diallo',               // ligne 30 : ton nom
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                color: Colors.deepOrange,
              ),
            ),
          ],
        ),
      ),
    );
  }
}