import 'package:flutter/material.dart';

import '../estilo.dart';

class ItemPerfil extends StatelessWidget {
  final IconData icone;
  final String rotulo;
  final String valor;
  final Color corFundo;
  final Color corIcone;

  const ItemPerfil({
    super.key,
    required this.icone,
    required this.rotulo,
    required this.valor,
    required this.corFundo,
    required this.corIcone,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: corFundo,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icone, size: 18, color: corIcone),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rotulo,
                  style: const TextStyle(fontSize: 13, color: Cores.cinza),
                ),
                Text(
                  valor,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
