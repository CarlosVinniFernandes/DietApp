import 'package:get/get.dart';
import '../rotas.dart';
import 'package:flutter/material.dart';

import '../data/alimentos_data.dart';
import '../estilo.dart';
import '../models/alimento.dart';
import '../widgets/alimento_card.dart';

class CatalogoPage extends StatelessWidget {
  final String categoria;

  const CatalogoPage({super.key, this.categoria = ''});

  @override
  Widget build(BuildContext context) {
    String titulo = 'Catálogo de alimentos';
    if (categoria != '') {
      titulo = categoria;
    }

    List<Alimento> lista = [];
    for (final alimento in alimentos) {
      if (categoria == '' || alimento.categoria == categoria) {
        lista.add(alimento);
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(titulo)),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Toque em um alimento para ver os detalhes.',
                style: TextStyle(color: Cores.cinza),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: lista.length,
              itemBuilder: (context, index) {
                final alimento = lista[index];
                return AlimentoCard(
                  alimento: alimento,
                  onTap: () => Get.toNamed(Rotas.alimento(alimento.id)),
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: Text(
              'Valores aproximados e apenas ilustrativos.',
              style: TextStyle(fontSize: 12, color: Cores.cinza),
            ),
          ),
        ],
      ),
    );
  }
}
