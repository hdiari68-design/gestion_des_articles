import 'package:flutter/material.dart';
import '../models/article.dart';

class AjoutArticlePage extends StatefulWidget {
  const AjoutArticlePage({super.key});

  @override
  State<AjoutArticlePage> createState() => _AjoutArticlePageState();
}

class _AjoutArticlePageState extends State<AjoutArticlePage> {
  final _formKey = GlobalKey<FormState>();
  final _nomCtrl = TextEditingController();
  final _prixCtrl = TextEditingController();
  final _qteCtrl = TextEditingController();

  void _ajouter() {
    if (!_formKey.currentState!.validate()) return;
    articles.value = [
      ...articles.value,
      Article(
        nom: _nomCtrl.text.trim(),
        prix: double.parse(_prixCtrl.text.replaceAll(',', '.')),
        quantite: int.parse(_qteCtrl.text),
      ),
    ];
    _nomCtrl.clear();
    _prixCtrl.clear();
    _qteCtrl.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Article ajouté')),
    );
  }

  @override
  void dispose() {
    _nomCtrl.dispose();
    _prixCtrl.dispose();
    _qteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajout')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nomCtrl,
                decoration: const InputDecoration(labelText: "Nom de l'article"),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Nom obligatoire' : null,
              ),
              TextFormField(
                controller: _prixCtrl,
                decoration: const InputDecoration(labelText: 'Prix'),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    (v == null || double.tryParse(v.replaceAll(',', '.')) == null)
                        ? 'Prix invalide'
                        : null,
              ),
              TextFormField(
                controller: _qteCtrl,
                decoration: const InputDecoration(labelText: 'Quantité'),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    (v == null || int.tryParse(v) == null) ? 'Quantité invalide' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _ajouter, child: const Text('Ajouter')),
            ],
          ),
        ),
      ),
    );
  }
}