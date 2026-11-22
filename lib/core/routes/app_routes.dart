import 'package:flutter/material.dart';
import '../../repositories/doacao_repository.dart';
import '../../screens/cadastro/cadastro_doacao_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/listagem/listagem_doacoes_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String cadastroDoacao = '/cadastro';
  static const String listagemDoacoes = '/listagem';

  static Map<String, WidgetBuilder> buildRoutes(DoacaoRepository repository) {
    return {
      home: (_) => MainNavigationShell(repository: repository),
      cadastroDoacao: (_) => Scaffold(
            appBar: AppBar(title: const Text('Cadastrar Doação')),
            body: CadastroDoacaoScreen(repository: repository),
          ),
      listagemDoacoes: (_) => Scaffold(
            appBar: AppBar(title: const Text('Buscar Doações')),
            body: ListagemDoacoesScreen(repository: repository),
          ),
    };
  }
}

class MainNavigationShell extends StatefulWidget {
  final DoacaoRepository repository;

  const MainNavigationShell({super.key, required this.repository});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _indiceAtual = 0;

  void _alterarAba(int novoIndice) {
    setState(() => _indiceAtual = novoIndice);
  }

  @override
  Widget build(BuildContext context) {
    final titulos = [
      'Doa Aí - Início',
      'Cadastrar Doação',
      'Doações Disponíveis',
    ];

    final telas = [
      HomeScreen(
        repository: widget.repository,
        onNavigateTab: _alterarAba,
      ),
      CadastroDoacaoScreen(
        repository: widget.repository,
        onCadastroSucesso: () => _alterarAba(2),
      ),
      ListagemDoacoesScreen(
        repository: widget.repository,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(titulos[_indiceAtual]),
      ),
      body: IndexedStack(
        index: _indiceAtual,
        children: telas,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indiceAtual,
        onDestinationSelected: _alterarAba,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_box_outlined),
            selectedIcon: Icon(Icons.add_box),
            label: 'Doar',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Buscar',
          ),
        ],
      ),
    );
  }
}
