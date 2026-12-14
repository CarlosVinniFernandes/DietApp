import 'package:get/get.dart';
import '../rotas.dart';
import 'package:flutter/material.dart';

import '../estilo.dart';
import '../data/alimentos_data.dart';
import '../widgets/linha_info.dart';

class DetalhePage extends StatelessWidget {
  final String? id;

  const DetalhePage({super.key, required this.id});

  String formatar(double valor) {
    return valor.toStringAsFixed(1).replaceAll('.', ',');
  }

  @override
  Widget build(BuildContext context) {
    final alimento = alimentos.firstWhereOrNull((item) => item.id == id);
    if (alimento == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Alimento não encontrado')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Get.offNamed(Rotas.catalogo),
            child: const Text('Ver catálogo'),
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(alimento.nome)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Chip(
              label: Text(alimento.categoria),
              avatar: const Icon(Icons.restaurant),
            ),
            Text(
              alimento.nome,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              alimento.descricao,
              style: const TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Cores.cinza,
              ),
            ),
            const SizedBox(height: 18),

            Card(
              color: Colors.white,
              elevation: 0,
              shape: formatoCard,
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'INFORMAÇÃO NUTRICIONAL',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Cores.verdeEscuro,
                        letterSpacing: 0.6,
                      ),
                    ),
                    const SizedBox(height: 6),
                    LinhaInfo(rotulo: 'Porção', valor: alimento.porcao),
                    const Divider(height: 1),
                    LinhaInfo(
                      rotulo: 'Calorias',
                      valor: '${alimento.calorias} kcal',
                      destaque: true,
                    ),
                    const Divider(height: 1),
                    LinhaInfo(
                      rotulo: 'Proteína',
                      valor: '${formatar(alimento.proteina)} g',
                    ),
                    const Divider(height: 1),
                    LinhaInfo(
                      rotulo: 'Carboidratos',
                      valor: '${formatar(alimento.carboidratos)} g',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            OutlinedButton.icon(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Voltar ao catálogo'),
            ),
          ],
        ),
      ),
    );
  }
}
