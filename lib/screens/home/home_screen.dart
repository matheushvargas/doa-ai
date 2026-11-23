import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../repositories/doacao_repository.dart';
import '../../widgets/doacao_card.dart';

class HomeScreen extends StatelessWidget {
  final DoacaoRepository repository;
  final ValueChanged<int>? onNavigateTab;

  const HomeScreen({
    super.key,
    required this.repository,
    this.onNavigateTab,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: repository,
      builder: (context, _) {
        final doacoes = repository.todasDoacoes;
        final recentes = doacoes.take(3).toList();

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.green.shade700, Colors.green.shade500],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.volunteer_activism, color: Colors.white, size: 32),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Bem-vindo ao Doa Aí!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Conectamos quem deseja doar a quem mais precisa na sua região, de forma simples e rápida.',
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '${doacoes.length} doações cadastradas na comunidade',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (onNavigateTab != null) {
                          onNavigateTab!(1);
                        } else {
                          Navigator.pushNamed(context, AppRoutes.cadastroDoacao);
                        }
                      },
                      icon: const Icon(Icons.add_circle_outline),
                      label: const Text('Quero Doar'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        if (onNavigateTab != null) {
                          onNavigateTab!(2);
                        } else {
                          Navigator.pushNamed(context, AppRoutes.listagemDoacoes);
                        }
                      },
                      icon: const Icon(Icons.search),
                      label: const Text('Buscar Doações'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Doações Recentes',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      if (onNavigateTab != null) {
                        onNavigateTab!(2);
                      } else {
                        Navigator.pushNamed(context, AppRoutes.listagemDoacoes);
                      }
                    },
                    child: const Text('Ver todas'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ...recentes.map(
                (doacao) => DoacaoCard(
                  doacao: doacao,
                  onTapContato: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Entre em contato com ${doacao.nomeDoador}: ${doacao.contatoDoador}',
                        ),
                      ),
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
