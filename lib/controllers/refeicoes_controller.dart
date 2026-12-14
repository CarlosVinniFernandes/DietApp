import 'package:get/get.dart';
import '../models/refeicao.dart';

class RefeicoesController extends GetxController {
  final refeicoes = <Refeicao>[].obs;
  int get totalKcal => refeicoes.fold(0, (soma, item) => soma + item.calorias);

  void registrar(Refeicao refeicao) => refeicoes.insert(0, refeicao);
}
