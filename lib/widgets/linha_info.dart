import 'package:flutter/material.dart';

import '../estilo.dart';

class LinhaInfo extends StatelessWidget {
  final String rotulo;
  final String valor;
  final bool destaque;

  const LinhaInfo({
    super.key,
    required this.rotulo,
    required this.valor,
    this.destaque = false,
  });

  @override
  Widget build(BuildContext context) {
    Color corValor = Cores.texto;
    if (destaque) {
      corValor = Cores.verdeEscuro;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            rotulo,
            style: const TextStyle(fontSize: 15, color: Cores.cinza),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              valor,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: corValor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
