import 'package:get/get.dart';

class HidratacaoController extends GetxController {
  final int meta = 8;
  final int mlPorCopo = 250;

  final copos = 0.obs;

  int get mlBebidos => copos.value * mlPorCopo;
  double get progresso => copos.value / meta;
  bool get metaAlcancada => copos.value >= meta;

  void beberCopo() {
    if (copos.value < meta) {
      copos.value++;
    }
  }

  void removerCopo() {
    if (copos.value > 0) {
      copos.value--;
    }
  }

  void zerar() {
    copos.value = 0;
  }
}
