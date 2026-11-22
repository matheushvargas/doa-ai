import 'package:flutter_test/flutter_test.dart';
import 'package:doa_ai/models/doacao.dart';
import 'package:doa_ai/repositories/doacao_repository.dart';

void main() {
  group('Testes do modelo Doacao', () {
    test('valida doacao com todos os campos preenchidos', () {
      final doacao = Doacao(
        id: '10',
        titulo: 'Cobertor Casal',
        descricao: 'Cobertor novo higienizado',
        categoria: 'Roupas e Calçados',
        regiao: 'Centro',
        nomeDoador: 'João',
        contatoDoador: '(47) 99999-0000',
        dataCriacao: DateTime(2026, 11, 21),
      );

      expect(doacao.isValida, isTrue);
      expect(doacao.status, StatusDoacao.disponivel);
    });

    test('invalida doacao quando titulo ou contato estao vazios', () {
      final doacaoInvalida = Doacao(
        id: '11',
        titulo: '   ',
        descricao: 'Item sem título',
        categoria: 'Outros',
        regiao: 'Centro',
        nomeDoador: 'João',
        contatoDoador: '',
        dataCriacao: DateTime(2026, 11, 21),
      );

      expect(doacaoInvalida.isValida, isFalse);
    });

    test('converte para Map e volta para Doacao', () {
      final original = Doacao(
        id: '12',
        titulo: 'Mochila Escolar',
        descricao: 'Mochila resistente azul',
        categoria: 'Livros e Material Escolar',
        regiao: 'Zona Sul',
        nomeDoador: 'Paula',
        contatoDoador: '(47) 98888-7777',
        dataCriacao: DateTime(2026, 11, 20),
        status: StatusDoacao.reservada,
      );

      final mapa = original.toMap();
      final copia = Doacao.fromMap(mapa);

      expect(copia.id, original.id);
      expect(copia.titulo, original.titulo);
      expect(copia.status, StatusDoacao.reservada);
    });
  });

  group('Testes do DoacaoRepository (cadastro e filtros)', () {
    late DoacaoRepository repository;

    setUp(() {
      repository = DoacaoRepository();
    });

    test('adiciona nova doacao na lista', () {
      final totalAntes = repository.todasDoacoes.length;
      final nova = Doacao(
        id: '99',
        titulo: 'Fogão 4 Bocas',
        descricao: 'Funcionando perfeitamente',
        categoria: 'Móveis e Eletros',
        regiao: 'Zona Leste',
        nomeDoador: 'Roberto',
        contatoDoador: '(47) 97777-9999',
        dataCriacao: DateTime(2026, 11, 21),
      );

      repository.adicionarDoacao(nova);

      expect(repository.todasDoacoes.length, totalAntes + 1);
      expect(repository.todasDoacoes.first.id, '99');
    });

    test('da erro ao tentar adicionar doacao invalida', () {
      final invalida = Doacao(
        id: '100',
        titulo: '',
        descricao: '',
        categoria: 'Outros',
        regiao: 'Centro',
        nomeDoador: '',
        contatoDoador: '',
        dataCriacao: DateTime(2026, 11, 21),
      );

      expect(() => repository.adicionarDoacao(invalida), throwsArgumentError);
    });

    test('filtra doacoes por categoria', () {
      final alimentos = repository.filtrar(categoria: 'Alimentos');
      expect(alimentos, isNotEmpty);
      expect(alimentos.every((d) => d.categoria == 'Alimentos'), isTrue);
    });

    test('filtra doacoes por regiao', () {
      final zonaNorte = repository.filtrar(regiao: 'Zona Norte');
      expect(zonaNorte, isNotEmpty);
      expect(zonaNorte.every((d) => d.regiao == 'Zona Norte'), isTrue);
    });

    test('filtra combinando busca, categoria e regiao', () {
      final resultado = repository.filtrar(
        termoBusca: 'Cesta',
        categoria: 'Alimentos',
        regiao: 'Centro',
      );
      expect(resultado.length, 1);
      expect(resultado.first.titulo, contains('Cesta Básica'));
    });

    test('atualiza status para reservada e filtra apenas disponiveis', () {
      final idAlvo = repository.todasDoacoes.first.id;
      repository.atualizarStatus(idAlvo, StatusDoacao.reservada);

      final disponiveis = repository.filtrar(apenasDisponiveis: true);
      expect(disponiveis.any((d) => d.id == idAlvo), isFalse);
    });
  });
}
