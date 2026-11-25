import 'package:flutter/material.dart';

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil'),
        backgroundColor: const Color(0xFF4DC4D6),               // ligne 11
      ),
      body: Stack(                                               // ligne 13
        children: [
          // Dégradé principal : bleu-violet -> turquoise -> blanc
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF6F7FEA),
                  Color(0xFFA8E6EE),
                  Color(0xFFF3F3F6),
                  Color(0xFFF6F3DC),
                ],
                stops: [0.0, 0.45, 0.8, 1.0],
              ),
            ),
          ),
          // Touche rose en haut à droite
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(                          // ligne 33
                center: Alignment.topRight,
                radius: 1.0,
                colors: [Color(0x99E2A9E6), Color(0x00E2A9E6)],
              ),
            ),
          ),
          // Contenu
          const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_basket, size: 130, color: Color(0xFFE53935)),
                SizedBox(height: 20),
                Text(
                  'Gestion des articles',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4CAF50),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Bienvenue dans votre application!',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2F80D8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}