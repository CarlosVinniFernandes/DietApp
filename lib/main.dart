import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'estilo.dart';
import 'pages/home_page.dart';
import 'pages/perfil_page.dart';
import 'pages/cadastro_page.dart';
import 'pages/categorias_page.dart';
import 'pages/dicas_page.dart';
import 'pages/hidratacao_page.dart';
import 'pages/catalogo_page.dart';
import 'pages/detalhe_page.dart';
import 'rotas.dart';
import 'controllers/hidratacao_controller.dart';
import 'controllers/refeicoes_controller.dart';

void main() {
  runApp(const DietApp());
}

class DietApp extends StatelessWidget {
  const DietApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'DietApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Cores.verde),
        scaffoldBackgroundColor: Cores.fundo,
        appBarTheme: const AppBarTheme(
          backgroundColor: Cores.verde,
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Cores.verde,
            foregroundColor: Colors.white,
            minimumSize: const Size(64, 54),
            shape: const StadiumBorder(),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Cores.verdeEscuro,
            backgroundColor: Colors.white,
            minimumSize: const Size(64, 54),
            shape: const StadiumBorder(),
            side: const BorderSide(color: Cores.verde, width: 2),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      builder: (context, child) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: child,
        ),
      ),
      initialBinding: BindingsBuilder(() {
        Get.put(HidratacaoController(), permanent: true);
        Get.put(RefeicoesController(), permanent: true);
      }),
      initialRoute: Rotas.home,
      getPages: [
        GetPage(name: Rotas.home, page: () => const HomePage()),
        GetPage(name: Rotas.perfil, page: () => const PerfilPage()),
        GetPage(name: Rotas.cadastro, page: () => const CadastroPage()),
        GetPage(name: Rotas.categorias, page: () => const CategoriasPage()),
        GetPage(name: Rotas.dicas, page: () => const DicasPage()),
        GetPage(name: Rotas.hidratacao, page: () => const HidratacaoPage()),
        GetPage(
          name: Rotas.catalogo,
          page: () =>
              CatalogoPage(categoria: Get.parameters['categoria'] ?? ''),
        ),
        GetPage(
          name: Rotas.detalhe,
          page: () => DetalhePage(id: Get.parameters['id']),
        ),
      ],
    );
  }
}
