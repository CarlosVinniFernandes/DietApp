# DietApp

Aplicativo em Flutter para consulta de informações nutricionais, registro de refeições e acompanhamento do consumo de água.

[Aplicação web](https://carlosvinnifernandes.github.io/DietApp/app/) · [Apresentação técnica](https://carlosvinnifernandes.github.io/DietApp/)

## Funcionalidades

- Catálogo de alimentos com filtro por categoria e informações nutricionais por porção.
- Registro de refeições com validação de nome, quantidade e calorias.
- Resumo da sessão com total de refeições, calorias e volume de água consumido.
- Controle de hidratação com meta de oito copos de 250 ml.

O catálogo contém dados locais ilustrativos. Os registros de refeições e hidratação ficam em memória até o encerramento ou a recarga do aplicativo.

## Arquitetura

O aplicativo usa GetX para gerenciar as rotas, registrar dependências e compartilhar estado entre telas. O ponto de entrada em [main.dart](lib/main.dart) configura o tema, as [rotas nomeadas](lib/rotas.dart) e os controllers da sessão.

| Diretório | Responsabilidade |
| --- | --- |
| [models](lib/models) | Estrutura dos dados de alimentos, refeições e dicas |
| [data](lib/data) | Catálogo e dicas disponíveis localmente |
| [controllers](lib/controllers) | Registro das refeições, cálculo de calorias e controle de hidratação |
| [pages](lib/pages) | Telas, formulários e navegação |
| [widgets](lib/widgets) | Componentes visuais compartilhados |

O catálogo recebe a categoria pela URL. A página de detalhes identifica o alimento pelo caminho `/alimento/:id`, independentemente da posição do item na lista filtrada.

O `RefeicoesController` calcula o total de calorias a partir da lista observável de refeições. O `HidratacaoController` calcula o volume consumido e o progresso a partir da quantidade de copos. Os componentes `Obx` atualizam as áreas da interface que dependem desses valores.

## Execução local

Versões utilizadas no desenvolvimento: Flutter 3.41.9 e Dart 3.11.5.

```sh
flutter pub get
flutter run -d chrome
```

Para executar no Android, selecione um dispositivo ou emulador disponível com `flutter devices` e execute `flutter run -d <id>`.

## Verificação

```sh
flutter analyze
flutter test
```

Os [testes](test/widget_test.dart) cobrem a navegação por categoria e identificador, a validação das refeições, os limites do contador de água e a atualização do resumo entre telas.
