abstract final class Rotas {
  static const home = '/';
  static const perfil = '/perfil';
  static const cadastro = '/refeicoes';
  static const categorias = '/categorias';
  static const dicas = '/dicas';
  static const hidratacao = '/hidratacao';
  static const catalogo = '/catalogo';
  static const detalhe = '/alimento/:id';
  static String alimento(String id) => detalhe.replaceFirst(':id', id);
}
