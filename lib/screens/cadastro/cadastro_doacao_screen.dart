import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../models/doacao.dart';
import '../../repositories/doacao_repository.dart';

class CadastroDoacaoScreen extends StatefulWidget {
  final DoacaoRepository repository;
  final VoidCallback? onCadastroSucesso;

  const CadastroDoacaoScreen({
    super.key,
    required this.repository,
    this.onCadastroSucesso,
  });

  @override
  State<CadastroDoacaoScreen> createState() => _CadastroDoacaoScreenState();
}

class _CadastroDoacaoScreenState extends State<CadastroDoacaoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tituloController = TextEditingController();
  final _descricaoController = TextEditingController();
  final _nomeDoadorController = TextEditingController();
  final _contatoController = TextEditingController();

  String _categoriaSelecionada = AppConstants.categorias.first;
  String _regiaoSelecionada = AppConstants.regioes.first;

  @override
  void dispose() {
    _tituloController.dispose();
    _descricaoController.dispose();
    _nomeDoadorController.dispose();
    _contatoController.dispose();
    super.dispose();
  }

  void _salvarDoacao() {
    if (!_formKey.currentState!.validate()) return;

    final novaDoacao = Doacao(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      titulo: _tituloController.text.trim(),
      descricao: _descricaoController.text.trim(),
      categoria: _categoriaSelecionada,
      regiao: _regiaoSelecionada,
      nomeDoador: _nomeDoadorController.text.trim(),
      contatoDoador: _contatoController.text.trim(),
      dataCriacao: DateTime.now(),
    );

    widget.repository.adicionarDoacao(novaDoacao);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Doação cadastrada com sucesso!'),
        backgroundColor: Colors.green,
      ),
    );

    _formKey.currentState!.reset();
    _tituloController.clear();
    _descricaoController.clear();
    _nomeDoadorController.clear();
    _contatoController.clear();

    if (widget.onCadastroSucesso != null) {
      widget.onCadastroSucesso!();
    } else if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Cadastrar Nova Doação',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              'Preencha as informações do item que você deseja doar.',
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 20),

            TextFormField(
              controller: _tituloController,
              decoration: const InputDecoration(
                labelText: 'Título da Doação *',
                hintText: 'Ex.: Cesta básica, Casaco de inverno, Cadeira...',
                prefixIcon: Icon(Icons.title),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Informe o título da doação'
                  : null,
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              initialValue: _categoriaSelecionada,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Categoria *',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: AppConstants.categorias
                  .map(
                    (cat) => DropdownMenuItem(
                      value: cat,
                      child: Text(cat, overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _categoriaSelecionada = val);
              },
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              initialValue: _regiaoSelecionada,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Região / Bairro *',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
              items: AppConstants.regioes
                  .map(
                    (reg) => DropdownMenuItem(
                      value: reg,
                      child: Text(reg, overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) setState(() => _regiaoSelecionada = val);
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _descricaoController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Descrição e Estado de Conservação *',
                hintText: 'Descreva detalhes como tamanho, quantidade ou estado...',
                alignLabelWithHint: true,
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Informe uma breve descrição'
                  : null,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _nomeDoadorController,
              decoration: const InputDecoration(
                labelText: 'Seu Nome *',
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Informe o nome do doador'
                  : null,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _contatoController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'WhatsApp ou Telefone para Contato *',
                hintText: 'Ex.: (47) 99999-0000',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Informe uma forma de contato'
                  : null,
            ),
            const SizedBox(height: 24),

            ElevatedButton.icon(
              onPressed: _salvarDoacao,
              icon: const Icon(Icons.check_circle_outline),
              label: const Text(
                'Publicar Doação',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
