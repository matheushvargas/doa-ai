import 'package:flutter/material.dart';
import '../models/doacao.dart';

class DoacaoCard extends StatelessWidget {
  final Doacao doacao;
  final VoidCallback? onTapContato;

  const DoacaoCard({
    super.key,
    required this.doacao,
    this.onTapContato,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    doacao.titulo,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Chip(
                  label: Text(
                    doacao.status.label,
                    style: const TextStyle(fontSize: 12, color: Colors.white),
                  ),
                  backgroundColor: doacao.status == StatusDoacao.disponivel
                      ? Colors.green.shade700
                      : Colors.orange.shade800,
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              doacao.descricao,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _InfoBadge(
                  icon: Icons.category_outlined,
                  label: doacao.categoria,
                ),
                _InfoBadge(
                  icon: Icons.location_on_outlined,
                  label: doacao.regiao,
                ),
                _InfoBadge(
                  icon: Icons.person_outline,
                  label: doacao.nomeDoador,
                ),
              ],
            ),
            const Divider(height: 24),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 4,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.phone_outlined, size: 18, color: Colors.grey),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        doacao.contatoDoador,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                TextButton.icon(
                  onPressed: onTapContato,
                  icon: const Icon(Icons.volunteer_activism_outlined, size: 18),
                  label: const Text('Quero Receber'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoBadge extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: Colors.green.shade800),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.green.shade900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
