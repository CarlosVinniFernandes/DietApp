import 'package:flutter/material.dart';

class Cores {
  static const Color verde = Color(0xFF2E7D4F);
  static const Color verdeEscuro = Color(0xFF1F5A38);
  static const Color verdeClaro = Color(0xFFE3F1E8);

  static const Color laranjaClaro = Color(0xFFFDF0E6);
  static const Color laranjaEscuro = Color(0xFF9A4A12);

  static const Color azul = Color(0xFF2F6FB7);
  static const Color azulEscuro = Color(0xFF1F4E8A);
  static const Color azulClaro = Color(0xFFE6EEF8);
  static const Color azulBorda = Color(0xFFD5DFEA);

  static const Color amareloClaro = Color(0xFFFBF1C9);
  static const Color amareloEscuro = Color(0xFF7A5E00);

  static const Color roxoClaro = Color(0xFFF0EAF7);
  static const Color roxoEscuro = Color(0xFF5B3A8C);

  static const Color texto = Color(0xFF1E2B24);
  static const Color cinza = Color(0xFF4F5F57);
  static const Color borda = Color(0xFFE2E9E5);
  static const Color fundo = Color(0xFFF5F8F6);
}

final RoundedRectangleBorder formatoCard = RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(16),
  side: const BorderSide(color: Cores.borda),
);
