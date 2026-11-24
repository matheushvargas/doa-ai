import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../models/doacao.dart';
import '../../repositories/doacao_repository.dart';
import '../../widgets/doacao_card.dart';

class ListagemDoacoesScreen extends StatefulWidget {
  final DoacaoRepository repository;

  const ListagemDoacoesScreen({
    super.key,
    required this.repository,
  });

  @override
  State<ListagemDoacoesScreen> createState() => _ListagemDoacoesScreenState();
}

class _ListagemDoacoesScreenState extends State<ListagemDoacoesScreen> {
  final _buscaController = TextEditingController();
  String _categoriaFiltro = 'Todas';
  String _regiaoFiltro = 'Todas';
  bool _apenasDisponiveis = false;

  @override
  void dispose() {
    _buscaController.dispose();
    super.dispose();
  }

  void _limparFiltros() {
    setState(() {
      _buscaController.clear();
      _categoriaFiltro = 'Todas';
      _regiaoFiltro = 'Todas';
      _apenasDisponiveis = false;
    });
  }

  void _exibirDetalhesDoacao(BuildContext context, Doacao doacao) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                doacao.titulo,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(doacao.descricao),
              const SizedBox(height: 16),
              Text('Categoria: ${doacao.categoria}'),
              Text('Região: ${doacao.regiao}'),
              Text('Doador(a): ${doacao.nomeDoador}'),
              Text(
                'Contato: ${doacao.contatoDoador}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              if (doacao.status == StatusDoacao.disponivel)
                ElevatedButton.icon(
                  onPressed: () {
                    widget.repository.atualizarStatus(
                      doacao.id,
                      StatusDoacao.reservada,
                    );
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Doação "${doacao.titulo}" reservada! Entre em contato com ${doacao.nomeDoador}: ${doacao.contatoDoador}',
                        ),
                        backgroundColor: Colors.green.shade700,
                      ),
                    );
                  },
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Reservar e Entrar em Contato'),
                )
              else
                OutlinedButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Fechar'),
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final categoriasOpcoes = ['Todas', ...AppConstants.categorias];
    final regioesOpcoes = ['Todas', ...AppConstants.regioes];

    return AnimatedBuilder(
      animation: widget.repository,
      builder: (context, _) {
        final doacoesFiltradas = widget.repository.filtrar(
          termoBusca: _buscaController.text,
          categoria: _categoriaFiltro,
          regiao: _regiaoFiltro,
          apenasDisponiveis: _apenasDisponiveis,
        );

        final temFiltroAtivo = _buscaController.text.isNotEmpty ||
            _categoriaFiltro != 'Todas' ||
            _regiaoFiltro != 'Todas' ||
            _apenasDisponiveis;

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                key: const Key('campo_busca'),
                controller: _buscaController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Buscar por item ou palavra-chave...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _buscaController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _buscaController.clear();
                            setState(() {});
                          },
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 12),

              // Filtros de categoria e regiao
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      key: const Key('filtro_categoria'),
                      initialValue: _categoriaFiltro,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Categoria',
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                      items: categoriasOpcoes
                          .map(
                            (cat) => DropdownMenuItem(
                              value: cat,
                              child: Text(
                                cat,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _categoriaFiltro = val);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      key: const Key('filtro_regiao'),
                      initialValue: _regiaoFiltro,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Região',
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                      items: regioesOpcoes
                          .map(
                            (reg) => DropdownMenuItem(
                              value: reg,
                              child: Text(
                                reg,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _regiaoFiltro = val);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  FilterChip(
                    key: const Key('chip_apenas_disponiveis'),
                    label: const Text('Apenas disponíveis'),
                    selected: _apenasDisponiveis,
                    onSelected: (val) =>
                        setState(() => _apenasDisponiveis = val),
                  ),
                  if (temFiltroAtivo)
                    TextButton.icon(
                      onPressed: _limparFiltros,
                      icon: const Icon(Icons.filter_alt_off, size: 16),
                      label: const Text('Limpar filtros'),
                    ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  '${doacoesFiltradas.length} resultado(s) encontrado(s)',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),
              ),

              Expanded(
                child: doacoesFiltradas.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 56,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Nenhuma doação encontrada para esses filtros.',
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: doacoesFiltradas.length,
                        itemBuilder: (context, index) {
                          final doacao = doacoesFiltradas[index];
                          return DoacaoCard(
                            doacao: doacao,
                            onTapContato: () =>
                                _exibirDetalhesDoacao(context, doacao),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
