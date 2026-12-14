import '../controllers/hidratacao_controller.dart';
import '../controllers/refeicoes_controller.dart';
import 'package:get/get.dart';
import '../rotas.dart';
import 'package:flutter/material.dart';

import '../estilo.dart';
import '../widgets/atalho_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.restaurant),
        title: const Text('DietApp'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Meu perfil',
            onPressed: () => Get.toNamed(Rotas.perfil),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Row(
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: Cores.verdeClaro,
                  child: Icon(Icons.eco, size: 38, color: Cores.verde),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bem-vindo!',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Consulte alimentos e registre suas refeições.',
                        style: TextStyle(fontSize: 15, color: Cores.cinza),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            Obx(() {
              final agua = Get.find<HidratacaoController>();
              final diario = Get.find<RefeicoesController>();
              return Card(
                color: Cores.verdeClaro,
                elevation: 0,
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Resumo da sessão',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Cores.verdeEscuro,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Refeições: ${diario.refeicoes.length}  •  ${diario.totalKcal} kcal',
                      ),
                      Text(
                        'Água: ${agua.mlBebidos} ml  •  ${agua.copos.value}/${agua.meta} copos',
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => Get.toNamed(Rotas.catalogo),
              icon: const Icon(Icons.list),
              label: const Text('Ver catálogo'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => Get.toNamed(Rotas.cadastro),
              icon: const Icon(Icons.add),
              label: const Text('Registrar refeição'),
            ),
            const SizedBox(height: 24),

            const Text(
              'EXPLORAR',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Cores.cinza,
                letterSpacing: 0.6,
              ),
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 112,
                    child: AtalhoCard(
                      titulo: 'Categorias',
                      icone: Icons.grid_view,
                      corFundo: Cores.verdeClaro,
                      corIcone: Cores.verdeEscuro,
                      onTap: () => Get.toNamed(Rotas.categorias),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 112,
                    child: AtalhoCard(
                      titulo: 'Dicas',
                      icone: Icons.lightbulb_outline,
                      corFundo: Cores.laranjaClaro,
                      corIcone: Cores.laranjaEscuro,
                      onTap: () => Get.toNamed(Rotas.dicas),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 112,
                    child: AtalhoCard(
                      titulo: 'Meu perfil',
                      icone: Icons.person_outline,
                      corFundo: Cores.roxoClaro,
                      corIcone: Cores.roxoEscuro,
                      onTap: () => Get.toNamed(Rotas.perfil),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 112,
                    child: AtalhoCard(
                      titulo: 'Hidratação',
                      icone: Icons.water_drop_outlined,
                      corFundo: Cores.azulClaro,
                      corIcone: Cores.azulEscuro,
                      onTap: () => Get.toNamed(Rotas.hidratacao),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            const Card(
              color: Cores.laranjaClaro,
              elevation: 0,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.water_drop,
                      color: Cores.laranjaEscuro,
                      size: 28,
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dica do dia',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Cores.laranjaEscuro,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Beba água ao longo do dia e inclua frutas e verduras nas refeições.',
                            style: TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
