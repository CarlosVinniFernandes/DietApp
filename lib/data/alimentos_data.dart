import '../models/alimento.dart';

const List<Alimento> alimentos = [
  Alimento(
    id: 'arroz',
    nome: 'Arroz branco',
    descricao:
        'Base de muitas refeições brasileiras. Combina muito bem com feijão.',
    categoria: 'Grãos e cereais',
    porcao: 'Porção de 100 g',
    calorias: 130,
    proteina: 2.7,
    carboidratos: 28,
  ),
  Alimento(
    id: 'feijao',
    nome: 'Feijão carioca',
    descricao:
        'Leguminosa rica em fibras e ferro, presente no prato do dia a dia.',
    categoria: 'Leguminosas',
    porcao: 'Porção de 100 g',
    calorias: 76,
    proteina: 4.8,
    carboidratos: 13.6,
  ),
  Alimento(
    id: 'banana',
    nome: 'Banana',
    descricao:
        'Fruta prática para levar no dia a dia, fonte de energia e de potássio.',
    categoria: 'Frutas',
    porcao: '1 unidade média (100 g)',
    calorias: 89,
    proteina: 1.1,
    carboidratos: 23,
  ),
  Alimento(
    id: 'frango',
    nome: 'Peito de frango',
    descricao: 'Carne magra e versátil, pode ser grelhada, cozida ou assada.',
    categoria: 'Carnes e ovos',
    porcao: 'Porção de 100 g',
    calorias: 165,
    proteina: 31,
    carboidratos: 0,
  ),
  Alimento(
    id: 'ovo',
    nome: 'Ovo cozido',
    descricao: 'Fonte de proteína fácil de preparar, bom para lanches.',
    categoria: 'Carnes e ovos',
    porcao: '1 unidade',
    calorias: 78,
    proteina: 6.3,
    carboidratos: 0.6,
  ),
];
