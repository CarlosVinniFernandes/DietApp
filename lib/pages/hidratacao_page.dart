import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/hidratacao_controller.dart';
import '../estilo.dart';
import '../widgets/copo.dart';

class HidratacaoPage extends GetView<HidratacaoController> {
  const HidratacaoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hidratação')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Obx(() {
              String mensagem =
                  'Faltam ${controller.meta - controller.copos.value} copos para a meta';
              Color corMensagem = Cores.azulEscuro;
              if (controller.metaAlcancada) {
                mensagem = 'Meta do dia alcançada!';
                corMensagem = Cores.verdeEscuro;
              }

              return Card(
                color: Colors.white,
                elevation: 0,
                shape: formatoCard,
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 42,
                        backgroundColor: Cores.azulClaro,
                        child: Icon(
                          Icons.water_drop,
                          size: 44,
                          color: Cores.azulEscuro,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '${controller.copos.value} de ${controller.meta} copos',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${controller.mlBebidos} ml bebidos hoje',
                        style: const TextStyle(
                          fontSize: 15,
                          color: Cores.cinza,
                        ),
                      ),
                      const SizedBox(height: 14),
                      LinearProgressIndicator(
                        value: controller.progresso,
                        minHeight: 12,
                        borderRadius: BorderRadius.circular(6),
                        backgroundColor: Cores.azulClaro,
                        color: Cores.azul,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        mensagem,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: corMensagem,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),

            Obx(() {
              final copos = controller.copos.value;
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: Copo(cheio: copos >= 1)),
                      const SizedBox(width: 10),
                      Expanded(child: Copo(cheio: copos >= 2)),
                      const SizedBox(width: 10),
                      Expanded(child: Copo(cheio: copos >= 3)),
                      const SizedBox(width: 10),
                      Expanded(child: Copo(cheio: copos >= 4)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: Copo(cheio: copos >= 5)),
                      const SizedBox(width: 10),
                      Expanded(child: Copo(cheio: copos >= 6)),
                      const SizedBox(width: 10),
                      Expanded(child: Copo(cheio: copos >= 7)),
                      const SizedBox(width: 10),
                      Expanded(child: Copo(cheio: copos >= 8)),
                    ],
                  ),
                ],
              );
            }),
            const SizedBox(height: 20),

            Row(
              children: [
                SizedBox(
                  width: 64,
                  child: OutlinedButton(
                    onPressed: controller.removerCopo,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      foregroundColor: Cores.azulEscuro,
                      side: const BorderSide(color: Cores.azul, width: 2),
                    ),
                    child: const Icon(Icons.remove),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: controller.beberCopo,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Cores.azul,
                    ),
                    icon: const Icon(Icons.add),
                    label: const Text('Bebi 1 copo (250 ml)'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: controller.zerar,
              child: const Text(
                'Zerar contador',
                style: TextStyle(
                  color: Cores.cinza,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
