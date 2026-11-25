import 'package:flutter/material.dart';
import 'accueil_page.dart';
import 'list_page.dart';
import 'ajout_article_page.dart';
import 'infos_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  int index = 0;

  List<Widget> pages = [
    const AccueilPage(),
    const ListeArticlePage(),
    const AjoutArticlePage(),
    const InfosPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white.withOpacity(0.6),
        selectedIndex: index,
        onDestinationSelected: (value) {
          setState(() {
            index = value;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.list), label: 'Liste'),
          NavigationDestination(icon: Icon(Icons.add), label: 'Ajout'),
          NavigationDestination(icon: Icon(Icons.info), label: 'Infos'),
        ],
      ),
    );
  }
}