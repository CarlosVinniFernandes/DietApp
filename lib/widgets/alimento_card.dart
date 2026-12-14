import 'package:flutter/material.dart';

import '../estilo.dart';
import '../models/alimento.dart';

class AlimentoCard extends StatelessWidget {
  final Alimento alimento;
  final VoidCallback onTap;

  const AlimentoCard({super.key, required this.alimento, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: formatoCard,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        onTap: onTap,
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: Cores.amareloClaro,
          foregroundColor: Cores.amareloEscuro,
          child: Text(
            alimento.nome[0],
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(
          alimento.nome,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(alimento.porcao),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Cores.verdeClaro,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${alimento.calorias} kcal',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Cores.verdeEscuro,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Cores.cinza),
          ],
        ),
      ),
    );
  }
}
