import 'package:flutter/material.dart';

import '../estilo.dart';

class AtalhoCard extends StatelessWidget {
  final String titulo;
  final IconData icone;
  final Color corFundo;
  final Color corIcone;
  final VoidCallback onTap;

  const AtalhoCard({
    super.key,
    required this.titulo,
    required this.icone,
    required this.corFundo,
    required this.corIcone,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: formatoCard,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: corFundo,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icone, color: corIcone, size: 20),
              ),
              Text(
                titulo,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
