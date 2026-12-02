import 'package:flutter/material.dart';
import '../models/article.dart';

class ListeArticlePage extends StatefulWidget {
  const ListeArticlePage({super.key});

  @override
  State<ListeArticlePage> createState() => _ListeArticlePageState();
}

class _ListeArticlePageState extends State<ListeArticlePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liste')),
      body: ValueListenableBuilder<List<Article>>(
        valueListenable: articles,
        builder: (context, liste, _) {
          if (liste.isEmpty) {
            return const Center(child: Text('Aucun article pour le moment'));
          }
          return ListView.builder(
            itemCount: liste.length,
            itemBuilder: (context, i) {
              final a = liste[i];
              return ListTile(
                leading: const Icon(Icons.shopping_bag),
                title: Text(a.nom),
                subtitle: Text('${a.prix.toStringAsFixed(2)} \$ • Qté : ${a.quantite}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    final copie = [...articles.value]..removeAt(i);
                    articles.value = copie;
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}