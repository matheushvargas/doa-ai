import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:doa_ai/main.dart';
import 'package:doa_ai/repositories/doacao_repository.dart';

void main() {
  testWidgets('carrega a tela inicial com as doacoes recentes',
      (WidgetTester tester) async {
    final repository = DoacaoRepository();
    await tester.pumpWidget(DoaAiApp(repository: repository));

    expect(find.text('Bem-vindo ao Doa Aí!'), findsOneWidget);
    expect(find.text('Quero Doar'), findsOneWidget);
    expect(find.text('Buscar Doações'), findsOneWidget);
  });

  testWidgets('valida campos obrigatorios na tela de cadastro',
      (WidgetTester tester) async {
    final repository = DoacaoRepository();
    await tester.pumpWidget(DoaAiApp(repository: repository));

    await tester.tap(find.text('Quero Doar'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Publicar Doação'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Publicar Doação'));
    await tester.pump();

    expect(find.text('Informe o título da doação'), findsOneWidget);
  });

  testWidgets('busca doacao pelo campo de pesquisa na listagem',
      (WidgetTester tester) async {
    final repository = DoacaoRepository();
    await tester.pumpWidget(DoaAiApp(repository: repository));

    await tester.tap(find.byIcon(Icons.search_outlined));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('campo_busca')), 'Livros');
    await tester.pumpAndSettle();

    expect(find.text('Livros Didáticos Ensino Médio'), findsOneWidget);
  });
}
