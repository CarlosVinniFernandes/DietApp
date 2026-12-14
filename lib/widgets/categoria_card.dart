import 'package:flutter/material.dart';

import '../estilo.dart';

class CategoriaCard extends StatelessWidget {
  final String nome;
  final int quantidade;
  final Color corFundo;
  final Color corLetra;
  final VoidCallback onTap;

  const CategoriaCard({
    super.key,
    required this.nome,
    required this.quantidade,
    required this.corFundo,
    required this.corLetra,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    String texto = '$quantidade alimentos';
    if (quantidade == 1) {
      texto = '1 alimento';
    }

    return Card(
      color: Colors.white,
      elevation: 0,
      shape: formatoCard,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: corFundo,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  nome[0],
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: corLetra,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nome,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    texto,
                    style: const TextStyle(fontSize: 13, color: Cores.cinza),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
