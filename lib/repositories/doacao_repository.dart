import 'package:flutter/foundation.dart';
import '../models/doacao.dart';

class DoacaoRepository extends ChangeNotifier {
  // Dados iniciais para teste do app
  final List<Doacao> _doacoes = [
    Doacao(
      id: '1',
      titulo: 'Cesta Básica Completa',
      descricao: 'Arroz, feijão, óleo, macarrão e itens não perecíveis fechados.',
      categoria: 'Alimentos',
      regiao: 'Centro',
      nomeDoador: 'Maria Silva',
      contatoDoador: '(47) 99999-1111',
      dataCriacao: DateTime(2026, 11, 10),
    ),
    Doacao(
      id: '2',
      titulo: 'Agasalhos Infantis (4 a 6 anos)',
      descricao: 'Kit com 4 casacos e 3 calças de moletom em ótimo estado.',
      categoria: 'Roupas e Calçados',
      regiao: 'Zona Norte',
      nomeDoador: 'Carlos Oliveira',
      contatoDoador: '(47) 98888-2222',
      dataCriacao: DateTime(2026, 11, 12),
    ),
    Doacao(
      id: '3',
      titulo: 'Livros Didáticos Ensino Médio',
      descricao: 'Coleção completa de Matemática, Física e Português.',
      categoria: 'Livros e Material Escolar',
      regiao: 'Itajaí / Litoral Norte',
      nomeDoador: 'Ana Costa',
      contatoDoador: '(47) 97777-3333',
      dataCriacao: DateTime(2026, 11, 14),
    ),
  ];

  List<Doacao> get todasDoacoes => List.unmodifiable(_doacoes);

  void adicionarDoacao(Doacao novaDoacao) {
    if (!novaDoacao.isValida) {
      throw ArgumentError('Campos obrigatórios não preenchidos.');
    }
    _doacoes.insert(0, novaDoacao);
    notifyListeners();
  }

  void atualizarStatus(String id, StatusDoacao novoStatus) {
    final index = _doacoes.indexWhere((d) => d.id == id);
    if (index != -1) {
      _doacoes[index] = _doacoes[index].copyWith(status: novoStatus);
      notifyListeners();
    }
  }

  // Filtra por texto, categoria, regiao e status
  List<Doacao> filtrar({
    String termoBusca = '',
    String? categoria,
    String? regiao,
    bool apenasDisponiveis = false,
  }) {
    final busca = termoBusca.trim().toLowerCase();

    return _doacoes.where((doacao) {
      final bateBusca = busca.isEmpty ||
          doacao.titulo.toLowerCase().contains(busca) ||
          doacao.descricao.toLowerCase().contains(busca);

      final bateCategoria = categoria == null ||
          categoria.isEmpty ||
          categoria == 'Todas' ||
          doacao.categoria == categoria;

      final bateRegiao = regiao == null ||
          regiao.isEmpty ||
          regiao == 'Todas' ||
          doacao.regiao == regiao;

      final bateStatus =
          !apenasDisponiveis || doacao.status == StatusDoacao.disponivel;

      return bateBusca && bateCategoria && bateRegiao && bateStatus;
    }).toList();
  }
}
