import 'package:flutter/material.dart';

import '../data/dicas_data.dart';
import '../estilo.dart';

class DicasPage extends StatelessWidget {
  const DicasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dicas de alimentação')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: dicas.length,
              itemBuilder: (context, index) {
                final dica = dicas[index];
                return Card(
                  color: Colors.white,
                  elevation: 0,
                  shape: formatoCard,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 17,
                          backgroundColor: Cores.laranjaClaro,
                          foregroundColor: Cores.laranjaEscuro,
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                dica.titulo,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                dica.texto,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Cores.cinza,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 0, 24, 16),
            child: Text(
              'Dicas gerais, apenas como exemplo. Não substituem orientação de um profissional.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Cores.cinza),
            ),
          ),
        ],
      ),
    );
  }
}
