import 'package:flutter/material.dart';

import '../estilo.dart';

class Copo extends StatelessWidget {
  final bool cheio;

  const Copo({super.key, required this.cheio});

  @override
  Widget build(BuildContext context) {
    Color corFundo = Colors.white;
    Color corBorda = Cores.azulBorda;
    Color corIcone = Cores.azulBorda;
    if (cheio) {
      corFundo = Cores.azul;
      corBorda = Cores.azul;
      corIcone = Colors.white;
    }

    return AspectRatio(
      aspectRatio: 1.25,
      child: Container(
        decoration: BoxDecoration(
          color: corFundo,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: corBorda),
        ),
        child: Icon(Icons.local_drink, size: 28, color: corIcone),
      ),
    );
  }
}
