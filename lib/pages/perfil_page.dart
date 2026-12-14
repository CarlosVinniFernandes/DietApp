import 'package:get/get.dart';
import '../rotas.dart';
import 'package:flutter/material.dart';

import '../estilo.dart';
import '../widgets/item_perfil.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meu perfil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            const Center(
              child: CircleAvatar(
                radius: 56,
                backgroundColor: Cores.roxoClaro,
                child: Icon(Icons.person, size: 60, color: Cores.roxoEscuro),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Maria Souza',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.place_outlined, size: 16, color: Cores.cinza),
                SizedBox(width: 4),
                Text('Belém, PA', style: TextStyle(color: Cores.cinza)),
              ],
            ),
            const SizedBox(height: 20),

            Card(
              color: Colors.white,
              elevation: 0,
              shape: formatoCard,
              margin: EdgeInsets.zero,
              child: const Column(
                children: [
                  ItemPerfil(
                    icone: Icons.flag_outlined,
                    rotulo: 'Objetivo',
                    valor: 'Comer de forma mais equilibrada',
                    corFundo: Cores.verdeClaro,
                    corIcone: Cores.verdeEscuro,
                  ),
                  Divider(height: 1),
                  ItemPerfil(
                    icone: Icons.schedule,
                    rotulo: 'Refeições por dia',
                    valor: '4 refeições',
                    corFundo: Cores.laranjaClaro,
                    corIcone: Cores.laranjaEscuro,
                  ),
                  Divider(height: 1),
                  ItemPerfil(
                    icone: Icons.favorite_border,
                    rotulo: 'Alimento favorito',
                    valor: 'Açaí',
                    corFundo: Cores.amareloClaro,
                    corIcone: Cores.amareloEscuro,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            ElevatedButton.icon(
              onPressed: () => Get.toNamed(Rotas.cadastro),
              icon: const Icon(Icons.add),
              label: const Text('Registrar refeição'),
            ),
          ],
        ),
      ),
    );
  }
}
