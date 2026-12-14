import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:dietapp/main.dart';
import 'package:dietapp/controllers/hidratacao_controller.dart';
import 'package:dietapp/rotas.dart';

void main() {
  tearDown(() => Get.reset());

  test('O contador respeita zero e a meta', () {
    final agua = HidratacaoController();
    agua.removerCopo();
    expect(agua.mlBebidos, 0);
    for (var i = 0; i < 10; i++) {
      agua.beberCopo();
    }
    expect(agua.progresso, 1);
    expect(agua.mlBebidos, 2000);
    agua.zerar();
    expect(agua.metaAlcancada, isFalse);
  });

  Future<void> iniciar(WidgetTester t) async {
    t.view.physicalSize = const Size(360, 740);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await t.pumpWidget(const DietApp());
    await t.pumpAndSettle();
    expect(find.text('Bem-vindo!'), findsOneWidget);
  }

  Future<void> tocar(WidgetTester t, String texto) async {
    final alvo = find.text(texto);
    await t.ensureVisible(alvo);
    await t.pumpAndSettle();
    await t.tap(alvo);
    await t.pumpAndSettle();
  }

  testWidgets('Categoria com acento, detalhe por ID e retorno', (t) async {
    await iniciar(t);
    await tocar(t, 'Categorias');
    await tocar(t, 'Grãos e cereais');
    expect(find.text('Banana'), findsNothing);
    await tocar(t, 'Arroz branco');
    expect(Get.currentRoute, '/alimento/arroz');
    expect(find.text('INFORMAÇÃO NUTRICIONAL'), findsOneWidget);
    await tocar(t, 'Voltar ao catálogo');
    expect(find.text('Grãos e cereais'), findsOneWidget);
    Get.toNamed(Rotas.alimento('inexistente'));
    await t.pumpAndSettle();
    expect(find.text('Alimento não encontrado'), findsOneWidget);
  });

  testWidgets('Hidratação compartilhada com o início', (t) async {
    await iniciar(t);
    await tocar(t, 'Hidratação');
    await tocar(t, 'Bebi 1 copo (250 ml)');
    Get.back();
    await t.pumpAndSettle();
    expect(find.textContaining('250 ml'), findsOneWidget);
    await tocar(t, 'Hidratação');
    expect(find.text('1 de 8 copos'), findsOneWidget);
  });

  testWidgets('Valida e soma refeições pelo perfil', (t) async {
    await iniciar(t);
    await tocar(t, 'Meu perfil');
    await tocar(t, 'Registrar refeição');
    await tocar(t, 'Cadastrar');
    expect(find.text('Informe a quantidade'), findsOneWidget);
    for (final valor in ['-1', '200', '320']) {
      final campos = find.byType(TextFormField);
      await t.enterText(campos.at(0), 'Almoço');
      await t.enterText(campos.at(1), '1 prato');
      await t.enterText(campos.at(2), valor);
      await tocar(t, 'Cadastrar');
      if (valor == '-1') {
        expect(find.textContaining('não negativo'), findsOneWidget);
      }
    }
    expect(find.text('Nesta sessão • 520 kcal'), findsOneWidget);
    for (var i = 0; i < 2; i++) {
      Get.back();
      await t.pumpAndSettle();
    }
    expect(find.textContaining('Refeições: 2  •  520 kcal'), findsOneWidget);
    await tocar(t, 'Dicas');
    expect(find.text('Dicas de alimentação'), findsOneWidget);
  });
}
