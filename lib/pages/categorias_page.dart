import 'package:get/get.dart';
import '../rotas.dart';
import 'package:flutter/material.dart';

import '../data/alimentos_data.dart';
import '../estilo.dart';
import '../widgets/categoria_card.dart';

class CategoriasPage extends StatelessWidget {
  const CategoriasPage({super.key});

  int contar(String nomeCategoria) {
    int total = 0;
    for (final alimento in alimentos) {
      if (alimento.categoria == nomeCategoria) {
        total = total + 1;
      }
    }
    return total;
  }

  void abrir(String nome) =>
      Get.toNamed(Rotas.catalogo, parameters: {'categoria': nome});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categorias')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Escolha um grupo para ver os alimentos.',
              style: TextStyle(color: Cores.cinza),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 190,
                children: [
                  CategoriaCard(
                    nome: 'Frutas',
                    quantidade: contar('Frutas'),
                    corFundo: Cores.amareloClaro,
                    corLetra: Cores.amareloEscuro,
                    onTap: () => abrir('Frutas'),
                  ),
                  CategoriaCard(
                    nome: 'Grãos e cereais',
                    quantidade: contar('Grãos e cereais'),
                    corFundo: Cores.verdeClaro,
                    corLetra: Cores.verdeEscuro,
                    onTap: () => abrir('Grãos e cereais'),
                  ),
                  CategoriaCard(
                    nome: 'Leguminosas',
                    quantidade: contar('Leguminosas'),
                    corFundo: Cores.laranjaClaro,
                    corLetra: Cores.laranjaEscuro,
                    onTap: () => abrir('Leguminosas'),
                  ),
                  CategoriaCard(
                    nome: 'Carnes e ovos',
                    quantidade: contar('Carnes e ovos'),
                    corFundo: Cores.roxoClaro,
                    corLetra: Cores.roxoEscuro,
                    onTap: () => abrir('Carnes e ovos'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
