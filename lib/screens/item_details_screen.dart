import 'package:flutter/material.dart';
import 'package:me_pdm/app_state.dart';
import 'package:me_pdm/models/lost_found_item.dart';

class ItemDetailsScreen extends StatelessWidget {
  const ItemDetailsScreen({super.key});

  Color _statusColor(LostFoundItem item) {
    if (item.isResolved) return const Color(0xFF475569);
    return item.status == 'Encontrado'
        ? const Color(0xFF15803D)
        : const Color(0xFFB45309);
  }

  Color _priorityColor(String priority) {
    switch (priority) {
      case 'Alta':
        return const Color(0xFFDC2626);
      case 'Média':
        return const Color(0xFFD97706);
      default:
        return const Color(0xFF2563EB);
    }
  }

  @override
  Widget build(BuildContext context) {
    final originalItem = ModalRoute.of(context)!.settings.arguments as LostFoundItem?;

    if (originalItem == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Detalhes')),
        body: const Center(
          child: Text('Nenhum item selecionado.'),
        ),
      );
    }

    final appState = AppStateScope.of(context);
    final item = appState.items.firstWhere(
      (e) =>
          e.name == originalItem.name &&
          e.date == originalItem.date &&
          e.location == originalItem.location,
      orElse: () => originalItem,
    );

    final statusColor = _statusColor(item);
    final priorityColor = _priorityColor(item.priority);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detalhes do objeto',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            onPressed: () {
              appState.toggleFavorite(item);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    item.isFavorite
                        ? 'Item removido dos favoritos.'
                        : 'Item salvo nos favoritos.',
                  ),
                ),
              );
            },
            icon: Icon(
              item.isFavorite ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Image.network(
              item.imageUrl,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            item.name,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _Tag(
                label: item.isResolved ? 'Resolvido' : item.status,
                color: statusColor,
              ),
              _Tag(
                label: item.category,
                color: const Color(0xFF2563EB),
              ),
              _Tag(
                label: 'Prioridade ${item.priority}',
                color: priorityColor,
              ),
            ],
          ),
          const SizedBox(height: 22),
          _DetailTile(label: 'Descrição', value: item.description),
          _DetailTile(label: 'Local', value: item.location),
          _DetailTile(label: 'Data', value: item.date),
          _DetailTile(label: 'Categoria', value: item.category),
          _DetailTile(label: 'Responsável pelo cadastro', value: item.registeredBy),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () {
              appState.markResolved(item);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Solicitação de devolução enviada.')),
              );
            },
            icon: const Icon(Icons.mark_email_read_outlined),
            label: const Text('Solicitar devolução'),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Contato simulado iniciado com sucesso.')),
              );
            },
            icon: const Icon(Icons.chat_bubble_outline_rounded),
            label: const Text('Entrar em contato'),
          ),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  final Color color;

  const _Tag({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  final String label;
  final String value;

  const _DetailTile({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF0F172A),
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}