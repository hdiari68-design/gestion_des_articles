import 'package:flutter/foundation.dart';

class Article {
  final String nom;
  final double prix;
  final int quantite;

  Article({required this.nom, required this.prix, required this.quantite});
}

final ValueNotifier<List<Article>> articles = ValueNotifier<List<Article>>([]);