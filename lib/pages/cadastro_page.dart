import 'package:get/get.dart';
import '../controllers/refeicoes_controller.dart';
import '../models/refeicao.dart';
import 'package:flutter/material.dart';

import '../estilo.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final formKey = GlobalKey<FormState>();

  final nomeController = TextEditingController();
  final quantidadeController = TextEditingController();
  final caloriasController = TextEditingController();

  final diario = Get.find<RefeicoesController>();

  @override
  void dispose() {
    nomeController.dispose();
    quantidadeController.dispose();
    caloriasController.dispose();
    super.dispose();
  }

  void cadastrar() {
    final valido = formKey.currentState?.validate() ?? false;
    if (!valido) return;

    diario.registrar(
      Refeicao(
        nomeController.text.trim(),
        quantidadeController.text.trim(),
        int.parse(caloriasController.text.trim()),
      ),
    );
    formKey.currentState!.reset();
    FocusScope.of(context).unfocus();
  }

  InputDecoration decoracao(String rotulo, String exemplo) {
    return InputDecoration(
      labelText: rotulo,
      hintText: exemplo,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar refeição')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: nomeController,
                    decoration: decoracao(
                      'Alimento ou refeição',
                      'Ex.: Almoço',
                    ),
                    validator: (valor) {
                      if (valor == null || valor.trim().isEmpty) {
                        return 'Informe o nome da refeição';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: quantidadeController,
                    decoration: decoracao('Quantidade', 'Ex.: 1 prato'),
                    validator: (valor) {
                      if (valor == null || valor.trim().isEmpty) {
                        return 'Informe a quantidade';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: caloriasController,
                    keyboardType: TextInputType.number,
                    decoration: decoracao('Calorias (kcal)', 'Ex.: 520'),
                    validator: (valor) {
                      if (valor == null || valor.trim().isEmpty) {
                        return 'Informe as calorias';
                      }
                      if ((int.tryParse(valor.trim(), radix: 10) ?? -1) < 0) {
                        return 'Informe um número inteiro não negativo';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: cadastrar,
                    icon: const Icon(Icons.check),
                    label: const Text('Cadastrar'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Obx(
              () => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Nesta sessão • ${diario.totalKcal} kcal',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Cores.verdeEscuro,
                    ),
                  ),
                  for (final item in diario.refeicoes)
                    Card(
                      color: Cores.verdeClaro,
                      elevation: 0,
                      child: ListTile(
                        title: Text(item.nome),
                        subtitle: Text(
                          '${item.quantidade} • ${item.calorias} kcal',
                        ),
                      ),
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
